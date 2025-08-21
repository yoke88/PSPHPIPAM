<#
.SYNOPSIS
    Creates new vlan
.DESCRIPTION
    Creates new vlan
.EXAMPLE
    PS C:\> New-PhpIpamVlan -Params @{number=2323;name="test"}
    Create an vlan 2323 with name test
.INPUTS
    Hashtable contains vlan infos
.OUTPUTS
    Output (if any)
.NOTES
    General notes
#>
function New-PhpIpamVlan {

    [cmdletBinding()]
    Param(
        [parameter(Mandatory = $true, ValueFromPipeline = $true, ValueFromPipelineByPropertyName = $true, Position = 0)]
        [validateScript( { $_ -is [system.collections.hashtable] })]
        $Params = @{ }
    )
    begin {

    }
    process {
        $r = Invoke-PhpIpamExecute -method post -controller vlans -params $Params

        if ($r -and $r.success) {
            if ($r.id) {
                Get-PhpIpamVlanByID -id $r.id
            }
        } else {
            Write-Error $r
        }
    }
    end {

    }
}

Export-ModuleMember -Function New-PhpIpamVlan
