function create-configuration{
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$Name,
        [Parameter()]
        [string]$Version ="1.0.0",
        [Parameter(Mandatory)]
        [String]$Path
    )
    Write-Output "making config for $Name, with version $Version"
    New-Item -Path $Path -Name "$($Name).cfg" -ItemType file
    $Version | Out-File -FilePath "$Path\$($Name).cfg" -Force
}
$ConfigPath="C:\Users\Jason\MSSA-Lab\VsCode\configs"

create-configuration -Name "Testconfig" -Version "1.0.1" -Path $ConfigPath



