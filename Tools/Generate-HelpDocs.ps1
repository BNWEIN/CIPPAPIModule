function Export-HelpDocs {
    param (
        [string]$ModuleName = 'CIPPAPIModule',
        [string]$OutputPath = '.\Docs'
    )

    # The built .psm1 also exports aliases and private functions, only public functions get a page
    $PublicFunctions = (Get-ChildItem "$PSScriptRoot\..\CIPPAPIModule\public" -Recurse -Filter *.ps1).BaseName
    $Commands = Get-Command -Module $ModuleName -CommandType Function | Where-Object Name -In $PublicFunctions
    if (-not $Commands) { throw "No public functions found for $ModuleName" }
    Remove-Item "$OutputPath\*.md"
    foreach ($command in $Commands) {
        Get-HelpByMarkDown $command.Name > "$OutputPath\$($command.Name).md"
    }

    Write-Host "Help documents exported to: $OutputPath"
}