param(
 [Parameter(Mandatory)][ValidatePattern('^[a-zA-Z0-9_-]+$')][string]$RunId,
 [Parameter(Mandatory)][string]$TaskFile,
 [string]$Hub='C:\murali-projects',
 [switch]$Probe
)
$ErrorActionPreference='Stop'
$folder=Join-Path $Hub "runs/$RunId"
New-Item -ItemType Directory -Path $folder -Force | Out-Null
try{$lock=[IO.File]::Open("$folder/lock",'OpenOrCreate','ReadWrite','None')}
catch [IO.IOException]{Write-Output 'Run already active'; exit 0}
try{
 if(Test-Path "$folder/completed.txt"){Write-Output 'Run already completed'; exit 0}
 $task=Get-Content -LiteralPath $TaskFile -Raw
 $prompt="Read $Hub/AGENTS.md, CURRENT.md and the relevant handoff. Draft only. Do not send, post, publish or launch schedules. Task: $task"
 if(Test-Path "$folder/fallback.pending"){$code=1}
 elseif($Probe){$code=1; $output='usage limit reached'}
 else{
  $output=& codex exec $prompt 2>&1
  $code=$LASTEXITCODE
 }
 if($code -ne 0){
  if(!(Test-Path "$folder/fallback.pending") -and (($output | Out-String) -notmatch '(?i)usage limit|rate limit|insufficient.quota|context (window|length)|maximum.*tokens')){
   $output | Set-Content "$folder/codex-error.txt"
   throw 'Codex failed without an identifiable quota or token limit.'
  }
  Set-Content "$folder/fallback.pending" 'OpenCode owns the next attempt.'
  if($Probe){$output='Simulated OpenCode result'}
  else{
   $output=& opencode run --archived $prompt 2>&1
   if($LASTEXITCODE -ne 0){$output | Set-Content "$folder/opencode-error.txt"; throw 'OpenCode failed; retry the same RunId.'}
  }
  $owner='OpenCode'
 }else{$owner='Codex'}
 $output | Set-Content "$folder/result.txt"
 Set-Content "$folder/completed.tmp" $owner
 Move-Item "$folder/completed.tmp" "$folder/completed.txt" -Force
 Write-Output "Completed by $owner"
}finally{$lock.Dispose()}
