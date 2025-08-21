<#
.SYNOPSIS
    Get PhpIpam Vlan by vlan id
.DESCRIPTION
    Get PhpIpam Vlan by vlan id
.EXAMPLE
    PS C:\> New-PhpIpamVlan -Param @{"name"="vlan2"}

    id               : 8
    name             : vlan2
    description      :
    masterVlan    : 0
    permissions      :
    strictMode       : 1
    subnetOrdering   :
    order            :
    editDate         :
    showVLAN         : 0
    showVRF          : 0
    showSupernetOnly : 0
    DNS              :

    # get vlan by vlan id
    PS C:\> get-PhpIpamVlan 8

    # specify -id to using explicitly ById ParameterSet
    PS C:\> get-PhpIpamVlan -id 8


.INPUTS
    Inputs (if any)
.OUTPUTS
    Output (if any)
.NOTES
    General notes
#>
function Get-PhpIpamVlan {
    [cmdletbinding()]
    Param(

        [parameter(
            Mandatory = $true,
            ValueFromPipeline = $true,
            ValueFromPipelineByPropertyName = $true,
            position = 0,
            ParameterSetName = "ByID"
        )]
        [ValidateNotNullOrEmpty()]
        [int]$ID
    )

    begin {

    }
    process {
        if ($PSCmdlet.ParameterSetName -eq 'ByID') {
            $r=Invoke-PhpIpamExecute -method get -controller vlan -identifiers @($ID)
        }
        Resolve-PhpIpamExecuteResult -result $r
    }

    end {

    }
}

New-Alias -Name Get-PhpIpamVlanByVlanID -Value Get-PhpIpamVlan
new-alias -Name Get-PhpIpamVlanByID -Value Get-PhpIpamVlan
Export-ModuleMember -function  Get-PhpIpamVlan -alias "Get-PhpIpamVlanByVlanID", "Get-PhpIpamVlanByID"
