<#
.SYNOPSIS
Clears the whole CIPP queue history.

.DESCRIPTION
The Remove-CIPPQueue function deletes every queue entry and all task records, for all tenants.
The CIPP API cannot remove a single entry. You are asked to confirm before anything is deleted.

.EXAMPLE
Remove-CIPPQueue
Clears the whole queue history after you confirm.

.EXAMPLE
Remove-CIPPQueue -Confirm:$false
Clears the whole queue history without asking, for use in scripts.

.NOTES
Requires appropriate permissions to manage queue items.
#>

function Remove-CIPPQueue {
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param ()

    # In a process block, so that piped input, which cannot be bound, never clears the history
    process {
        if ($PSCmdlet.ShouldProcess('All queue entries and task records, for all tenants', 'Clear queue history')) {
            Write-Verbose 'Clearing the queue history'

            $endpoint = '/api/RemoveCippQueue'

            Invoke-CIPPRestMethod -Endpoint $endpoint -Method POST
        }
    }
}