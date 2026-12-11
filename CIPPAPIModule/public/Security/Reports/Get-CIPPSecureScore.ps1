<#
.SYNOPSIS
Retrieves the Microsoft Secure Score for a specified customer tenant.

.DESCRIPTION
The Get-CIPPSecureScore function queries the Microsoft Secure Score for a customer tenant via
CIPP and returns the latest snapshot enriched the same way the CIPP portal does: it computes the
overall percentage and comparative percentages, and joins the per-control breakdown with the
control profile metadata (title, threats, compliance frameworks).

.PARAMETER CustomerTenantID
The unique identifier of the customer tenant for which the secure score is retrieved.

.PARAMETER UseReportDB
Read the score and control profiles from the CIPP reporting database (/api/ListDBCache) instead of
querying Microsoft Graph live. Faster and not subject to Graph throttling, but only as fresh as the
last CIPP cache run (see CreatedDateTime), and History holds every cached snapshot instead of 7.

.EXAMPLE
Get-CIPPSecureScore -CustomerTenantID "contoso.onmicrosoft.com"

.EXAMPLE
Get-CIPPSecureScore -CustomerTenantID "contoso.onmicrosoft.com" -UseReportDB
#>
function Get-CIPPSecureScore {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB
    )

    Write-Verbose "Getting secure score for $CustomerTenantID."
    $Endpoint = '/api/ListGraphRequest'
    $CacheEndpoint = '/api/ListDBCache'

    if ($UseReportDB) {
        # The cache returns its snapshots oldest first; the live call returns newest first.
        $Scores = (Invoke-CIPPRestMethod -Endpoint $CacheEndpoint -Params @{
                tenantFilter = $CustomerTenantID
                type         = 'SecureScore'
            }).Results | Sort-Object createdDateTime -Descending
    } else {
        $Scores = (Invoke-CIPPRestMethod -Endpoint $Endpoint -Params @{
                tenantFilter = $CustomerTenantID
                Endpoint     = 'security/secureScores'
                '$count'     = $true
                noPagination = $true
                '$top'       = 7
            }).Results
    }

    $Latest = $Scores | Select-Object -First 1
    if (-not $Latest) {
        Write-Verbose 'No secure score data returned.'
        return
    }

    # Profile metadata for control titles/threats/compliance - matched by id == controlName.
    $Profiles = if ($UseReportDB) {
        (Invoke-CIPPRestMethod -Endpoint $CacheEndpoint -Params @{
            tenantFilter = $CustomerTenantID
            type         = 'SecureScoreControlProfiles'
        }).Results
    } else {
        (Invoke-CIPPRestMethod -Endpoint $Endpoint -Params @{
            tenantFilter = $CustomerTenantID
            Endpoint     = 'security/secureScoreControlProfiles'
            '$count'     = $true
            '$top'       = 999
        }).Results
    }
    $ProfileLookup = @{}
    foreach ($ControlProfile in $Profiles) { $ProfileLookup[$ControlProfile.id] = $ControlProfile }

    $ControlScores = foreach ($Control in $Latest.controlScores) {
        $Match = $ProfileLookup[$Control.controlName]
        [pscustomobject]@{
            ControlName           = $Control.controlName
            Title                 = $Match.title
            ScoreInPercentage     = $Control.scoreInPercentage
            Score                 = $Control.score
            Description           = $Control.description
            Threats               = $Match.threats
            ComplianceInformation = $Match.complianceInformation
            Remediation           = $Match.remediation
            RemediationImpact     = $Match.remediationImpact
            ImplementationCost    = $Match.implementationCost
            Tier                  = $Match.tier
            UserImpact            = $Match.userImpact
            ActionUrl             = $Match.actionUrl
            VendorInformation     = $Match.vendorInformation
            # Portal hides the 'Default' baseline entries; mirror that.
            ControlStateUpdates   = @($Match.controlStateUpdates | Where-Object { $_.state -ne 'Default' })
        }
    }

    [pscustomobject]@{
        CurrentScore           = $Latest.currentScore
        MaxScore               = $Latest.maxScore
        PercentageCurrent      = if ($Latest.maxScore) { [math]::Round(($Latest.currentScore / $Latest.maxScore) * 100) } else { 0 }
        PercentageVsAllTenants = [math]::Round([double]$Latest.averageComparativeScores[0].averageScore)
        PercentageVsSimilar    = [math]::Round([double]$Latest.averageComparativeScores[1].averageScore)
        CreatedDateTime        = $Latest.createdDateTime
        ControlScores          = $ControlScores
        History                = $Scores
    }
}
