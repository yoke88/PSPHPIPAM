<#
.SYNOPSIS
    Remove PhpIpam Vlan
.DESCRIPTION
    Remove PhpIpam Vlan
.EXAMPLE
    PS C:\> Remove-PhpIpamVlan -ID 20

.INPUTS
    Inputs (if any)
.OUTPUTS
    Output (if any)
.NOTES
    General notes
#>
function Remove-PhpIpamVlan{
    Param(
        [parameter(
            Mandatory=$true,
            ValueFromPipeline=$true,
            ValueFromPipelineByPropertyName=$true,
            Position=0,
            ParameterSetName="ByID"
        )]
        [int]$ID
    )
    BEGIN{

    }
    PROCESS{
        if($PSCmdlet.ParameterSetName -eq 'ByID'){
            $r=Invoke-PhpIpamExecute -method delete -controller vlan -params @{'id'=$id}
            if($r -and $r.success){
                return $true
            }else{
                return $false
            }
        }
    }
    END{

    }
}

Export-ModuleMember -Function Remove-PhpIpamVlan
