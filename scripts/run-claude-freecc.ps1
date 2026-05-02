# Claude Code via local free-claude-code proxy (normal permission prompts).
# Optional: set FCC_ANTHROPIC_AUTH_TOKEN / FCC_ANTHROPIC_BASE_URL to match .env (defaults shown below).
param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]] $ClaudeArgs
)

$repoRoot = $env:FCC_START_DIR
if (-not [string]::IsNullOrWhiteSpace($repoRoot)) {
    try {
        Set-Location -LiteralPath ((Resolve-Path -LiteralPath $repoRoot).Path)
    } catch {
        Write-Error "FCC_START_DIR is not a valid directory: $repoRoot"
        exit 1
    }
}
Remove-Item Env:\FCC_START_DIR -ErrorAction SilentlyContinue

$token = $env:FCC_ANTHROPIC_AUTH_TOKEN
if (-not $token) { $token = "freecc" }

$base = $env:FCC_ANTHROPIC_BASE_URL
if (-not $base) { $base = "http://localhost:8082" }

$env:ANTHROPIC_AUTH_TOKEN = $token
$env:ANTHROPIC_BASE_URL = $base

& claude @ClaudeArgs
