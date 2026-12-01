param()
$ErrorActionPreference = 'Stop'

function Invoke-DemoGit {
    & git -C $demoPath @args
    if ($LASTEXITCODE -ne 0) {
        throw "Git command failed: $($args -join ' ')"
    }
}

Get-Command git -ErrorAction Stop | Out-Null
$demoPath = Join-Path ([IO.Path]::GetTempPath()) ('git-conflict-demo-' + [Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $demoPath | Out-Null
Invoke-DemoGit init -b main
Invoke-DemoGit config --local user.name 'Git Practice'
Invoke-DemoGit config --local user.email 'practice@example.invalid'
Invoke-DemoGit config --local commit.gpgsign false
Invoke-DemoGit config --local core.autocrlf false
$emptyHooks = Join-Path $demoPath '.git/empty-hooks'
New-Item -ItemType Directory -Path $emptyHooks | Out-Null
Invoke-DemoGit config --local core.hooksPath $emptyHooks

$file = Join-Path $demoPath 'practice.md'
$encoding = [Text.UTF8Encoding]::new($false)
[IO.File]::WriteAllText($file, "Goal: practice branch collaboration.`n", $encoding)
Invoke-DemoGit add -- practice.md
Invoke-DemoGit commit -m 'Add practice goal'

Invoke-DemoGit switch -c practice/teammate
[IO.File]::WriteAllText($file, "Goal: practice opening a pull request.`n", $encoding)
Invoke-DemoGit commit -am 'Describe the teammate workflow'

Invoke-DemoGit switch main
[IO.File]::WriteAllText($file, "Goal: practice resolving a conflict.`n", $encoding)
Invoke-DemoGit commit -am 'Describe the main branch workflow'

& git -C $demoPath merge --no-edit practice/teammate
$mergeExitCode = $LASTEXITCODE
$unmerged = Invoke-DemoGit diff --name-only --diff-filter=U
if ($mergeExitCode -ne 1 -or $unmerged -ne 'practice.md') {
    throw "Expected one unresolved conflict in practice.md. Inspect $demoPath"
}

Write-Output "DEMO_PATH=$demoPath"
Write-Output 'Open practice.md in that directory, remove the conflict markers, then run git add practice.md and git commit there.'
Write-Output 'To cancel the exercise instead, run git merge --abort in the demo directory.'
