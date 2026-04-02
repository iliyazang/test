<#
.SYNOPSIS
    Brief description of what the function does.

.DESCRIPTION
    Detailed description of the function's purpose and behavior.

.PARAMETER Name
    Description of the Name parameter.

.PARAMETER Age
    Description of the Age parameter.

.EXAMPLE
    Invoke-SampleFunction -Name "Alice" -Age 30
    Description of what this example does.

.NOTES
    Author: Your Name
    Date:   2026-04-02
#>
function Invoke-SampleFunction {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, HelpMessage = "Enter a name")]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory = $false, Position = 1)]
        [ValidateRange(0, 150)]
        [int]$Age = 0
    )

    begin {
        Write-Verbose "Starting Invoke-SampleFunction"
        # Initialization logic here
    }

    process {
        try {
            # Main logic here
            Write-Output "Hello, $Name!"

            if ($Age -gt 0) {
                Write-Output "You are $Age years old."
            }
        }
        catch {
            Write-Error "An error occurred: $_"
        }
    }

    end {
        Write-Verbose "Invoke-SampleFunction complete"
        # Cleanup logic here
    }
}
