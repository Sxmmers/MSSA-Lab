function create-configuration{
    [CmdletBinding()]
    param(
        [Parameter(Mandatory, ValueFromPipeLine)]
        [string]$Name,
        [Parameter()]
        [string]$Version ="1.0.0",
        [Parameter(Mandatory)]
        [String]$Path,
        [Parameter()]
        [ValidateSet("Linux","Windows")]
        [string]$OperatingSystem="Windows"

    )

    begin{
        Write-Output "Begin Block"
        $CounterPassed=0
        $CounterFailed=0
    }

    process{
        try{
            Write-Output "making config for $Name, with version $Version for $OperatingSystem"
            New-Item -Path $Path -Name "$($Name).cfg" -ItemType file -ErrorAction Stop
            $Version | Out-File -FilePath "$Path\$($Name).cfg" -Force
            $OperatingSystem | Out-File -FilePath "$Path\$($Name).cfg" -Append -Force
            $CounterPassed++
        }catch{
            Write-Output $_.Exception.Message
            $CounterFailed++
        }
    }

    end{
        Write-Output "End Block"
        Write-Output "Configurations created: $CounterPassed, Configurations failed: $CounterFailed"
    }
}
$ConfigPath="C:\Users\Jason\MSSA-Lab\VsCode\configs"


$Names=@("testconfig1","testconfig2","testconfig3")

$Names | create-configuration -Path $ConfigPath
