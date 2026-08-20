$ErrorActionPreference = 'Stop'

$repository = 'bobby175/NusaCastStudio'
$tag = 'v1.8.6-beta'
$releaseTitle = 'NusaCast Studio v1.8.6 Beta'
$projectRoot = Split-Path -Parent $PSScriptRoot
$releaseDirectory = Join-Path $projectRoot 'release-v1.8.6-beta'
$notesFile = Join-Path $PSScriptRoot 'RELEASE_NOTES.md'
$assets = @(
    (Join-Path $releaseDirectory 'NusaCast-Studio-v1.8.6-beta-Setup.exe'),
    (Join-Path $releaseDirectory 'NusaCast-Live-v1.8.6-beta.apk'),
    (Join-Path $releaseDirectory 'NusaCast-Lite-Setup.exe')
)

function Invoke-GhWithRetry {
    param(
        [Parameter(Mandatory)]
        [string[]]$Arguments,
        [int]$MaximumAttempts = 6
    )

    for ($attempt = 1; $attempt -le $MaximumAttempts; $attempt++) {
        $previousErrorActionPreference = $ErrorActionPreference
        $ErrorActionPreference = 'Continue'
        try {
            $output = & gh @Arguments 2>&1
            $exitCode = $LASTEXITCODE
        }
        finally {
            $ErrorActionPreference = $previousErrorActionPreference
        }

        if ($exitCode -eq 0) {
            return $output
        }

        if ($attempt -eq $MaximumAttempts) {
            throw "Perintah gh gagal setelah $MaximumAttempts percobaan:`n$($output -join [Environment]::NewLine)"
        }

        $delay = [Math]::Min(5 * $attempt, 20)
        Write-Warning "Koneksi GitHub terputus. Mencoba kembali dalam $delay detik ($attempt/$MaximumAttempts)..."
        Start-Sleep -Seconds $delay
    }
}

if (!(Get-Command gh -ErrorAction SilentlyContinue)) {
    throw 'GitHub CLI belum tersedia.'
}

$authenticatedUser = Invoke-GhWithRetry -Arguments @('api', 'user', '--jq', '.login')
Write-Host "GitHub login: $authenticatedUser"

foreach ($asset in $assets) {
    if (!(Test-Path -LiteralPath $asset -PathType Leaf)) {
        throw "Asset release tidak ditemukan: $asset"
    }
}

if (!(Test-Path -LiteralPath $notesFile -PathType Leaf)) {
    throw "Catatan release tidak ditemukan: $notesFile"
}

$releaseExists = $false
for ($attempt = 1; $attempt -le 6; $attempt++) {
    $previousErrorActionPreference = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        $releaseCheck = & gh release view $tag --repo $repository 2>&1
        $releaseCheckExitCode = $LASTEXITCODE
    }
    finally {
        $ErrorActionPreference = $previousErrorActionPreference
    }

    if ($releaseCheckExitCode -eq 0) {
        $releaseExists = $true
        break
    }

    if (($releaseCheck -join ' ') -match 'release not found|HTTP 404') {
        break
    }

    if ($attempt -eq 6) {
        throw "Status release tidak dapat diperiksa:`n$($releaseCheck -join [Environment]::NewLine)"
    }

    Start-Sleep -Seconds ([Math]::Min(5 * $attempt, 20))
}

if (!$releaseExists) {
    try {
        Invoke-GhWithRetry -Arguments @(
            'release', 'create', $tag,
            '--repo', $repository,
            '--title', $releaseTitle,
            '--notes-file', $notesFile,
            '--prerelease'
        ) | Write-Host
    }
    catch {
        # A dropped response can occur after GitHub has already created the release.
        Invoke-GhWithRetry -Arguments @('release', 'view', $tag, '--repo', $repository) | Out-Null
    }
}

foreach ($asset in $assets) {
    Write-Host "Mengunggah $(Split-Path -Leaf $asset)..."
    Invoke-GhWithRetry -Arguments @(
        'release', 'upload', $tag, $asset,
        '--repo', $repository,
        '--clobber'
    ) | Write-Host
}

Invoke-GhWithRetry -Arguments @(
    'release', 'view', $tag,
    '--repo', $repository,
    '--json', 'url',
    '--jq', '.url'
) | Write-Host
