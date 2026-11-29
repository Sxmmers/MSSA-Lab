import-module -Name servermanager

Install-WindowsFeature -Name AD-Domain-Services -IncludeManagementTools

Import-Module -Name ADDSDeployment

$Password=ConvertTo-SecureString -String "SilentBolt11!!" -AsPlainText -Force

Install-ADDSForest -DomainName "Olympia.ca" -SafemodeAdministratorPassword $Password -InstallDns -DomainMode Winthreshold -ForestMode Winthreshold -Force -NoRebootOnCompletion

New-ADOrganizationalUnit -Name "Test" -Description "Example org"

$OU=Get-ADOrganizationalUnit -Filter {name -eq "Test"}

Set-ADOrganizationalUnit -Identity "OU=Test,DC=example,DC=com" -ProtectedFromAccidentalDeletion $false

$OU | remove-ADOrganizationalUnit