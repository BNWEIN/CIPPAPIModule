param(
    # The generated OpenAPI spec in a CyberDrain/CIPP monorepo checkout, by default one cloned next to this repo
    [string]$OpenApiPath = (Join-Path $PSScriptRoot '..\..\CIPP\backend\Config\openapi.json'),
    # Only report endpoints that accept one of these HTTP methods, e.g. -Method get
    [string[]]$Method
)

if (-not (Test-Path $OpenApiPath)) { throw "openapi.json not found at '$OpenApiPath'. Clone CyberDrain/CIPP next to this repo or pass -OpenApiPath." }

$OpenApi = Get-Content -Path $OpenApiPath -Raw | ConvertFrom-Json -AsHashtable
$AllCippApiModuleEndpoints = Get-ChildItem -Path (Join-Path $PSScriptRoot '..\CIPPAPIModule\public') -Recurse -File

$IgnoredEndpoints = @(
    'ExecListAppId' # This endpoint is used in the SAM setup and it might be a bad idea to have it in the CIPP API Module
    'ExecSendOrgMessage' # WIP Endpoint
    'ListUserSettings' # Relies on header parameters
    'AddSiteBulk' # Makes no sense to have this in the CIPP API Module, when you can just use the add single site endpoint in a foreach
    'CIPPOffboardingJob' # This endpoint is the endpoint another offboarding endpoint calls, so it should not be in the CIPP API Module
    'ExecDeviceCodeLogon' # Used for SAM setup. Cant even get here as you cant setup the API before you need this.
    'ListSharedMailboxStatistics' # Seems unused
    'ListSharepointSettings' # Seems unused
    'PublicPhishingCheck' # Moved to clone.cipp.app and is not supposed to be used from here anymore
    'PublicWebhooks' # Yeah no
    'RemoveWebhookAlert' # This feels like a bad idea
    'ExecGetCyberInsuranceReportPdf' # Returns a PDF file, not objects
    'ExecGetDomainReportPdf' # Returns a PDF file, not objects
    'ExecGetReportBuilderPdf' # Returns a PDF file, not objects
    'ExecUniversalSearchV2' # Backs the search box in the CIPP UI
    'ListSiteBrowser' # Backs the SharePoint file browser in the CIPP UI
    'ListSiteBrowserPermissions' # Backs the SharePoint file browser in the CIPP UI
    'ListIntuneSettingSearch' # Backs the Intune setting search drill-down in the CIPP UI
    'ListIntuneSettingDevices' # Backs the Intune setting search drill-down in the CIPP UI
    'ListPushSubscriptions' # Browser push subscriptions of the signed-in user
    'ExecRefreshMyAccess' # Refreshes the signed-in browser session's roles
    'ExecBackendURLs' # Links to the Azure resources behind the instance, for the settings page
    'ListPartnerTenantInfo' # Only feeds the partner tenant banner in the CIPP UI
    'ListApiEgress' # Instance diagnostics for superadmins
    'ListInstanceDiagnostics' # Instance diagnostics for superadmins
    'ListWorkerHealth' # Instance diagnostics for superadmins, and its Action parameter can cancel or reprioritise jobs on a GET
    'ExecMaintenanceScripts' # Hands out maintenance scripts to run by hand
    'ExecExtensionTest' # Connection test button on the extension settings page
    'ExecMailTest' # Test button for the mail processing setup
    'ExecGraphRequestProfile' # Developer tooling, nothing in the frontend calls it
    'ListGraphSchema' # Developer tooling, nothing in the frontend calls it
    'ListCippDocs' # Developer tooling, nothing in the frontend calls it
    'ListEmptyResults' # Test stub, always returns an empty array
    'ListGenericTestFunction' # Test stub
)

# One entry per /api/<Name> path in the spec, minus the ignored ones
$AllCippEndpoints = foreach ($Path in $OpenApi.paths.GetEnumerator()) {
    $Name = $Path.Key -replace '^/api/', ''
    if ($Name -in $IgnoredEndpoints) { continue }
    $Methods = @($Path.Value.Keys | Sort-Object)
    if ($Method -and -not ($Methods | Where-Object { $_ -in $Method })) { continue }
    [PSCustomObject]@{
        Name    = $Name
        Methods = $Methods -join ','
        Tag     = @($Path.Value.Values)[0].tags -join ','
    }
}

# Get the content of all the CIPP API Module endpoints and add them to an object
$AllCippApiModuleEndpointsContent = foreach ($endpoint in $AllCippApiModuleEndpoints) {
    $Content = Get-Content -Path $endpoint.FullName
    $Raw = $Content -join "`n"
    # ponytail: one method set per file, read from the text. A file wrapping two endpoints with different methods counts for both; parse the AST per Invoke-CIPPRestMethod call if that starts to matter
    $Post = $Raw -match '(?i)\bmethod\s*=?\s*[''"]?POST'
    $Variable = $Raw -match '(?i)\bmethod\s*=?\s*\$'
    [PSCustomObject]@{
        FullPath = $endpoint.FullName
        Name     = $endpoint.Name
        Content  = $Content
        # No literal POST means GET, the Invoke-CIPPRestMethod default
        Methods  = @(if ($Post -or $Variable) { 'post' }; if (-not $Post -or $Variable -or $Raw -match '(?i)\bmethod\s*=?\s*[''"]?GET') { 'get' })
    }
}

# With -Method, a wrapper only counts when it calls the endpoint with one of those methods
# Loop through all the CIPP API endpoints and test if they are present in the CIPP API Module somewhere in the content of $AllCippApiModuleEndpointsContent.Content
$Results = foreach ($endpoint in $AllCippEndpoints) {
    $ApiName = $endpoint.Name
    $Found = $AllCippApiModuleEndpointsContent | Where-Object { $_.Content -like "*'/api/$($ApiName)'*" -and (-not $Method -or ($_.Methods | Where-Object { $_ -in $Method })) }

    [PSCustomObject]@{
        APIEndpoint = $ApiName
        Methods     = $endpoint.Methods
        Tag         = $endpoint.Tag
        Status      = if ($Found) { 'Found' } else { 'Missing' }
        Location    = if ($Found) { $Found.Name -join ';' } else { 'N/A' }
        TargetFile  = if ($Found) { $Found.FullPath -join ';' } else { 'N/A' }
    }
}

if (-not $Results) {
    Write-Warning "No endpoints in the spec match -Method '$($Method -join ',')'. Nothing to report."
    return
}

Write-Host "`nCIPP API Endpoint Coverage Report`n" -ForegroundColor Cyan
Write-Host "================================`n" -ForegroundColor Cyan

foreach ($result in $Results) {
    Write-Host 'Endpoint: ' -NoNewline
    Write-Host $result.APIEndpoint -ForegroundColor Yellow -NoNewline
    Write-Host ' - Status: ' -NoNewline
    
    if ($result.Status -eq 'Found') {
        Write-Host $result.Status -ForegroundColor Green -NoNewline
        Write-Host ' in ' -NoNewline
        Write-Host $result.Location -ForegroundColor Blue
    } else {
        Write-Host $result.Status -ForegroundColor Red
    }
}

# Summary
$TotalEndpoints = @($Results).Count
$FoundEndpoints = @($Results | Where-Object { $_.Status -eq 'Found' }).Count
$MissingEndpoints = $TotalEndpoints - $FoundEndpoints
$Percentage = [math]::Round(($FoundEndpoints / $TotalEndpoints) * 100, 2)

Write-Host "`nSummary" -ForegroundColor Cyan
Write-Host "========`n" -ForegroundColor Cyan
Write-Host 'Total Endpoints: ' -NoNewline
Write-Host $TotalEndpoints -ForegroundColor Yellow
Write-Host 'Found: ' -NoNewline
Write-Host $FoundEndpoints -ForegroundColor Green
Write-Host 'Missing: ' -NoNewline
Write-Host $MissingEndpoints -ForegroundColor Red
Write-Host 'Percentage of Endpoints with a function: ' -NoNewline
Write-Host "$Percentage%" -ForegroundColor Yellow

# Export to CSV
$ExportDir = New-Item -ItemType Directory -Force -Path (Join-Path $PSScriptRoot '..\Output\Coverage')
$ExportPath = Join-Path $ExportDir.FullName "CIPPEndpointsCoverage_$(Get-Date -Format 'yyyyMMdd_HHmmss').csv"
$Results | Where-Object { $_.Status -ne 'Found' } | Sort-Object APIEndpoint | Export-Csv -Path $ExportPath -NoTypeInformation
# $Results | Export-Csv -Path $ExportPath -NoTypeInformation

Write-Host "`nExport Details" -ForegroundColor Cyan
Write-Host "==============`n" -ForegroundColor Cyan
Write-Host 'CSV exported to: ' -NoNewline
Write-Host $ExportPath -ForegroundColor Green

# Return results object for pipeline usage
# return $Results