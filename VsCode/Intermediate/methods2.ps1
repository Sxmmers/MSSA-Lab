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
        Write-Verbose "Begin Block"
        $CounterPassed=0
        $CounterFailed=0
    }

    process{
        try{
            Write-Verbose "making config for $Name, with version $Version for $OperatingSystem"
            New-Item -Path $Path -Name "$($Name).cfg" -ItemType file -ErrorAction Stop
            $Version | Out-File -FilePath "$Path\$($Name).cfg" -Force
            $OperatingSystem | Out-File -FilePath "$Path\$($Name).cfg" -Append -Force
            $CounterPassed++
        }catch{
            Write-Verbose $_.Exception.Message
            $CounterFailed++
        }
        Write-Debug "Configurations created: $CounterPassed"
        Write-Debug "Configurations failed: $CounterFailed"
    }

    end{
        Write-Verbose "End Block"
        Write-Output "Configurations created: $CounterPassed, Configurations failed: $CounterFailed"
    }
}
$ConfigPath="C:\Users\Jason\MSSA-Lab\VsCode\Intermediate"


$Names=@("testconfig1","testconfig2","testconfig3")

$Names | create-configuration -Path $ConfigPath -Verbose
