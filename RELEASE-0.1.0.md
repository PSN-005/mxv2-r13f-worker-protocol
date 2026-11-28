# MX-V2 R13F Worker Protocol v0.1.0

A standalone Windows x64 command-line component for developers integrating the MX-V2 R13F Worker protocol. It accepts one ASCII PING request on standard input and returns the matching nonce in a PONG response on standard output.

## Run the Worker

Requires Windows x64 and the .NET 10 runtime. Run `R13F.Worker.CompileOnly.exe --mx-worker-stdio-r13` and send one line ending in LF. Use the prefix `MXV2_R13F_PING ` followed by exactly 64 uppercase hexadecimal characters. The Worker returns `MXV2_R13F_PONG `, the same nonce, and LF, then exits with code 0. See the repository README for other exit codes.

## Windows download

| File | Size | SHA-256 |
| --- | ---: | --- |
| `R13F.Worker.CompileOnly.exe` | 170,064 bytes | `339B2E39C6C842F7B13AA51C42BA2158D566BBDECCBD6E4F50ED95E565BA5784` |

GitHub Actions run [45565537177](https://github.com/PSN-005/mxv2-r13f-worker-protocol/actions/runs/45565537177) built this unsigned candidate. All four protocol tests and the Windows version metadata check passed.

## License and signing

Apache-2.0. This release covers the standalone Worker. The executable is unsigned. See the repository’s code-signing policy for the signing status and approval process.

## Privacy

The Worker reads the request from standard input and writes its response to standard output. Its application code initiates no network requests or telemetry.
