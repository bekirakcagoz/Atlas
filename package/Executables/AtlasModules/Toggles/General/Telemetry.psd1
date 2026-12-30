@{
    Name        = 'Telemetry'
    # Disable is the state Atlas installs (the Disallow Telemetry and Disable CEIP install tweaks),
    # so Enable is the only choice that sends diagnostic data to Microsoft again.
    Description = 'Turns Windows telemetry and the Customer Experience Improvement Program on or off. Disable stops the DiagTrack service, which sends diagnostic data to Microsoft. Enable lets Windows choose the diagnostic level again and starts DiagTrack automatically.'
    Elevation   = 'Admin'
    States      = @(
        @{
            Name       = 'Disable'
            StateValue = 0
            Launcher   = '3. General Configuration\Telemetry\Disable Telemetry (default).cmd'
            Reboot     = 'None'
            Registry   = @(
                @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection'; Name = 'AllowTelemetry'; Type = 'DWord'; Data = 0 }
                @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\SQMClient\Windows'; Name = 'CEIPEnable'; Type = 'DWord'; Data = 0 }
                @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\AppV\CEIP'; Name = 'CEIPEnable'; Type = 'DWord'; Data = 0 }
            )
            Services   = @(
                @{ Name = 'DiagTrack'; StartupType = 4 }
                @{ Name = 'DiagTrack'; Operation = 'Stop'; AllowMissing = $true }
            )
        }
        @{
            Name       = 'Enable'
            StateValue = 1
            Launcher   = '3. General Configuration\Telemetry\Enable Telemetry.cmd'
            Reboot     = 'None'
            Registry   = @(
                @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection'; Name = 'AllowTelemetry'; Operation = 'Delete' }
                @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\SQMClient\Windows'; Name = 'CEIPEnable'; Operation = 'Delete' }
                @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\AppV\CEIP'; Name = 'CEIPEnable'; Operation = 'Delete' }
            )
            Services   = @(
                @{ Name = 'DiagTrack'; StartupType = 2 }
            )
        }
    )
}
