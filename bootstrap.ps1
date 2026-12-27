param([string]$Hub='C:\murali-projects',[string]$ProfileRoot=$env:USERPROFILE)
$ErrorActionPreference='Stop'
$Hub=[IO.Path]::GetFullPath($Hub)
$catalog=Join-Path $ProfileRoot '.codex/skills'
foreach($path in @($Hub,"$Hub/projects","$Hub/handoffs",$catalog)){
  New-Item -ItemType Directory -Path $path -Force | Out-Null
}
foreach($item in Get-ChildItem "$PSScriptRoot/hub" -File){
  if(!(Test-Path "$Hub/$($item.Name)")){Copy-Item -LiteralPath $item.FullName -Destination $Hub}
}
$pointer="For Murali project work, read $Hub\AGENTS.md and $Hub\CURRENT.md first."
foreach($relative in '.codex/AGENTS.md','.claude/CLAUDE.md','.config/opencode/AGENTS.md'){
  $file=Join-Path $ProfileRoot $relative
  New-Item -ItemType Directory -Path (Split-Path $file) -Force | Out-Null
  if(!(Test-Path $file) -or !(Select-String -LiteralPath $file -SimpleMatch $pointer -Quiet)){Add-Content -LiteralPath $file -Value ("`n"+$pointer)}
}
foreach($relative in '.agents/skills','.claude/skills','.config/opencode/skills'){
  $dest=Join-Path $ProfileRoot $relative
  New-Item -ItemType Directory -Path $dest -Force | Out-Null
  foreach($skill in Get-ChildItem -LiteralPath $catalog -Directory){
    $link=Join-Path $dest $skill.Name
    if((Test-Path "$($skill.FullName)/SKILL.md") -and !(Test-Path $link)){New-Item -ItemType Junction -Path $link -Target $skill.FullName | Out-Null}
  }
}
if(!(Test-Path "$Hub/skills")){New-Item -ItemType Junction -Path "$Hub/skills" -Target $catalog | Out-Null}
if($ProfileRoot -eq $env:USERPROFILE){[Environment]::SetEnvironmentVariable('MURALI_HUB',$Hub,'User')}
Write-Output "Hub ready: $Hub"
Copy-Item -LiteralPath "$PSScriptRoot/run-with-failover.ps1" -Destination "$Hub/run-with-failover.ps1"
