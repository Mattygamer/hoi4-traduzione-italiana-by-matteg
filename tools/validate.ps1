param([string]$In,[string]$Out)
$rx=[regex]'^ ([^\s:#]+):0 "(.*)"$'
$a=[IO.File]::ReadAllLines($In,[Text.Encoding]::UTF8); $b=[IO.File]::ReadAllLines($Out,[Text.Encoding]::UTF8)
function Tok($s){ $t=@(); foreach($m in [regex]::Matches($s,'\$[^\$\s]+\$|§.|\[[^\]]*\]|£\w+|\\n|#\w+')){ $t+=$m.Value }; ($t | Sort-Object) -join '|' }
$bad=@()
if($a.Count -ne $b.Count){ "LINE COUNT MISMATCH in=$($a.Count) out=$($b.Count)"; }
for($i=0;$i -lt [Math]::Min($a.Count,$b.Count);$i++){
  $ma=$rx.Match($a[$i]); $mb=$rx.Match($b[$i])
  if(-not $mb.Success){ $bad+="L$($i+1) FORMAT: $($b[$i])"; continue }
  if($ma.Groups[1].Value -ne $mb.Groups[1].Value){ $bad+="L$($i+1) KEY: $($ma.Groups[1].Value) -> $($mb.Groups[1].Value)"; continue }
  if((Tok $ma.Groups[2].Value) -ne (Tok $mb.Groups[2].Value)){ $bad+="L$($i+1) TOKENS $($ma.Groups[1].Value): [$(Tok $ma.Groups[2].Value)] vs [$(Tok $mb.Groups[2].Value)]" }
  if($mb.Groups[2].Value -match '(?<!\\)"'){ $bad+="L$($i+1) QUOTE $($ma.Groups[1].Value)" }
}
"checked $($a.Count) lines, problems: $($bad.Count)"; $bad | Select-Object -First 30
