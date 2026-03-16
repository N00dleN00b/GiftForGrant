$htmlPath = 'c:\Users\numar\Downloads\4yearanniversary!\index.html'
$picPath  = 'c:\Users\numar\Downloads\4yearanniversary!\pictures\'

$html     = [System.IO.File]::ReadAllText($htmlPath, [System.Text.Encoding]::UTF8)

$carB64     = [System.IO.File]::ReadAllText($picPath + 'car_b64.txt').Trim()
$catB64     = [System.IO.File]::ReadAllText($picPath + 'cat_b64.txt').Trim()
$potB64     = [System.IO.File]::ReadAllText($picPath + 'pothole_b64.txt').Trim()
$trashB64   = [System.IO.File]::ReadAllText($picPath + 'trash_b64.txt').Trim()
$roadB64    = [System.IO.File]::ReadAllText($picPath + 'cornbackgorund_b64.txt').Trim()
$chicagoB64 = [System.IO.File]::ReadAllText($picPath + 'chicagobackground_b64.txt').Trim()

$imgVars = "
var IMG_CAR     = 'data:image/jpeg;base64,$carB64';
var IMG_CAT     = 'data:image/jpeg;base64,$catB64';
var IMG_HOLE    = 'data:image/jpeg;base64,$potB64';
var IMG_TRASH   = 'data:image/jpeg;base64,$trashB64';
var IMG_ROAD    = 'data:image/jpeg;base64,$roadB64';
var IMG_CHICAGO = 'data:image/jpeg;base64,$chicagoB64';"

$marker = "var ORIG_YOU_SRC = document.getElementById('char-you')    ? document.getElementById('char-you').src    : '';"
$html   = $html.Replace($marker, $marker + $imgVars)

[System.IO.File]::WriteAllText($htmlPath, $html, [System.Text.Encoding]::UTF8)
Write-Output "Done - images embedded"
