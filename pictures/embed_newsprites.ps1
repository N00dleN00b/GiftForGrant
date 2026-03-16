$html = 'c:\Users\numar\Downloads\4yearanniversary!\index.html'
$pics = 'c:\Users\numar\Downloads\4yearanniversary!\pictures\'

function ToB64($path) {
  $bytes = [System.IO.File]::ReadAllBytes($path)
  return [Convert]::ToBase64String($bytes)
}

Write-Host "Reading index.html..."
$content = [System.IO.File]::ReadAllText($html)

Write-Host "Encoding fullboyfriendprecisionaimsprite.png..."
$courierFull = 'data:image/png;base64,' + (ToB64($pics + 'fullboyfriendprecisionaimsprite.png'))
Write-Host "Encoding fullclumsygfanimation.png..."
$scholarFull = 'data:image/png;base64,' + (ToB64($pics + 'fullclumsygfanimation.png'))
Write-Host "Encoding couplecutscenecute.png..."
$coupleCute  = 'data:image/png;base64,' + (ToB64($pics + 'couplecutscenecute.png'))
Write-Host "Encoding falloutoutcouplesmooch.png (large file, please wait)..."
$coupleSmooch = 'data:image/png;base64,' + (ToB64($pics + 'falloutoutcouplesmooch.png'))

$anchor = "var IMG_FALLOUT_CUT  = '"
$injection = "var IMG_COURIER_FULL  = '$courierFull';`nvar IMG_SCHOLAR_FULL  = '$scholarFull';`nvar IMG_COUPLE_CUTE   = '$coupleCute';`nvar IMG_COUPLE_SMOOCH = '$coupleSmooch';`n$anchor"

if ($content.Contains($anchor)) {
  $content = $content.Replace($anchor, $injection)
  [System.IO.File]::WriteAllText($html, $content, [System.Text.Encoding]::UTF8)
  Write-Host "SUCCESS - all 4 new sprites embedded."
} else {
  Write-Host "ERROR - anchor not found."
  $idx = $content.IndexOf('IMG_FALLOUT_CUT')
  Write-Host "IMG_FALLOUT_CUT found at char index: $idx"
}
