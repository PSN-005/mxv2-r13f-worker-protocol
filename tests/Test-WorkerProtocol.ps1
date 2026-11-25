# Development-only Worker stdio protocol test on an isolated GitHub-hosted Windows runner.
$ErrorActionPreference = 'Stop'
$exe = Join-Path (Resolve-Path (Join-Path $PSScriptRoot '..')) 'out/R13F.Worker.CompileOnly.exe'
if (-not [Environment]::Is64BitProcess -or -not (Test-Path -LiteralPath $exe -PathType Leaf)) { throw 'R1C19_BAD_WINDOWS_TEST_ENVIRONMENT' }

function Invoke-Case {
    param([string]$Name, [string]$Mode, [AllowNull()][string]$Line, [int]$Exit, [string]$Output)
    $psi = [System.Diagnostics.ProcessStartInfo]::new()
    $psi.FileName = $exe
    $psi.Arguments = $Mode
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true
    $psi.RedirectStandardInput = $true
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $proc = [System.Diagnostics.Process]::new()
    $proc.StartInfo = $psi
    $started = $false
    try {
        $started = $proc.Start()
        if (-not $started) { throw "${Name}_PROCESS_START_FAILED" }
        if ($null -ne $Line) {
            $proc.StandardInput.Write($Line + "`n") # ASCII + LF, never CRLF
            $proc.StandardInput.Flush()
        }
        $proc.StandardInput.Close()
        if (-not $proc.WaitForExit(15000)) { throw "${Name}_TIMEOUT" }
        $actualExit = $proc.ExitCode
        $actualOut = $proc.StandardOutput.ReadToEnd()
        $actualErr = $proc.StandardError.ReadToEnd()
        if ($actualExit -ne $Exit) { throw "${Name}_EXIT_EXPECTED_${Exit}_ACTUAL_${actualExit}_ERR_${actualErr}" }
        if ($actualOut -cne $Output) { throw "${Name}_STDOUT_MISMATCH" }
        if ($actualErr.Length -ne 0) { throw "${Name}_UNEXPECTED_STDERR" }
        Write-Host "${Name}=PASS_EXIT_${actualExit}"
    }
    finally {
        if ($started -and -not $proc.HasExited) {
            $proc.Kill()
            $proc.WaitForExit()
        }
        $proc.Dispose()
    }
}

$nonce = 'A' * 64
Invoke-Case -Name 'R1C19_T1_VALID' -Mode '--mx-worker-stdio-r13' -Line ('MXV2_R13F_PING ' + $nonce) -Exit 0 -Output ('MXV2_R13F_PONG ' + $nonce + "`n")
Invoke-Case -Name 'R1C19_T2_WRONG_MODE' -Mode '--invalid-mode' -Line $null -Exit 64 -Output ''
Invoke-Case -Name 'R1C19_T3_WRONG_PREFIX' -Mode '--mx-worker-stdio-r13' -Line ('INVALID_R13F_PING ' + $nonce) -Exit 65 -Output ''
Invoke-Case -Name 'R1C19_T4_LOWERCASE' -Mode '--mx-worker-stdio-r13' -Line ('MXV2_R13F_PING ' + ('a' * 64)) -Exit 66 -Output ''
Write-Host 'R1C19_WINDOWS_CI_PROTOCOL=PASS_4_OF_4'
Write-Host 'R1C19_AUTHENTICATED_ADMISSION=NOT_ATTEMPTED'
Write-Host 'R1C19_PRODUCTION_GATE=CLOSED'
