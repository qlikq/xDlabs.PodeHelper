#Requires -Version 7.0

BeforeAll {
    $ProjectRoot = Split-Path -Path $PSScriptRoot -Parent
    $Manifest = Get-ChildItem -Path (Join-Path $ProjectRoot 'Output') -Filter '*.psd1' -Recurse | Select-Object -First 1
    if ($Manifest) {
        Import-Module $Manifest.FullName -Force
    }
}

Describe 'xDlabs.PodeHelper' {
    It 'Generates a Tailwind + DaisyUI page with theme and content' {
        $html = New-xDPodePage -Title 'TestApp' -Badge 'NOC' -Theme 'night' -Content '<p>Hello</p>'
        $html | Should -Match 'data-theme="night"'
        $html | Should -Match 'daisyui'
        $html | Should -Match '<p>Hello</p>'
    }

    It 'Generates a live-refreshing table for an API endpoint' {
        $tbl = New-xDPodeLiveTable -Id 'orders' -ApiUrl '/api/orders' -Columns @('orderId', 'status') -RefreshSeconds 5
        $tbl | Should -Match '/api/orders'
        $tbl | Should -Match '5000'
    }
}

Describe 'Documentation Coverage (ELI5)' {
    It 'Every exported function has Synopsis, Description, Examples, and Parameter descriptions' {
        $commands = Get-Command -Module 'xDlabs.PodeHelper' -CommandType Function
        $commands.Count | Should -BeGreaterThan 0

        foreach ($cmd in $commands) {
            $help = Get-Help -Name $cmd.Name -Full
            $help.Synopsis | Should -Not -BeNullOrEmpty -Because "$($cmd.Name) must have Synopsis"
            ($help.Description | Out-String).Trim() | Should -Not -BeNullOrEmpty -Because "$($cmd.Name) must have Description"
            @($help.Examples.Example).Count | Should -BeGreaterThan 0 -Because "$($cmd.Name) must have at least one Example"

            $commonParams = [System.Management.Automation.PSCmdlet]::CommonParameters + [System.Management.Automation.PSCmdlet]::OptionalCommonParameters
            foreach ($p in $cmd.Parameters.Keys | Where-Object { $_ -notin $commonParams }) {
                $paramHelp = $help.Parameters.Parameter | Where-Object { $_.Name -eq $p }
                ($paramHelp.Description | Out-String).Trim() | Should -Not -BeNullOrEmpty -Because "$($cmd.Name) parameter -$p must have Description"
            }
        }
    }
}
