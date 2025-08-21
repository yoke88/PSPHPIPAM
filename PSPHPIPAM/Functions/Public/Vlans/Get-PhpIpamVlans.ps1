function Get-PhpIpamVlans{
    [cmdletbinding()]
    param(

    )
    $r=Invoke-PhpIpamExecute -method get -controller vlans
    Resolve-PhpIpamExecuteResult -result $r
}

New-Alias -Name Get-PhpIpamAllVlans -Value Get-PhpIpamVlans
Export-ModuleMember -Function Get-PhpIpamVlans -Alias Get-PhpIpamAllVlans
