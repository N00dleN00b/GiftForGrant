$htmlPath = 'c:\Users\numar\Downloads\4yearanniversary!\index.html'
$picPath  = 'c:\Users\numar\Downloads\4yearanniversary!\pictures\'
$html     = [System.IO.File]::ReadAllText($htmlPath, [System.Text.Encoding]::UTF8)

function ToB64($file) {
    $bytes = [System.IO.File]::ReadAllBytes($file)
    return [System.Convert]::ToBase64String($bytes)
}

$roachB64     = ToB64($picPath + 'roach.jpg')
$courierB64   = ToB64($picPath + 'bfpresecionaimanimation.jpg')
$scholarB64   = ToB64($picPath + 'clumsygfanimation.jpg')
$falloutCutB64 = ToB64($picPath + 'bfgffallout.jpg')

$newVars = "
var IMG_ROACH        = 'data:image/jpeg;base64," + $roachB64 + "';
var IMG_COURIER_SHEET = 'data:image/jpeg;base64," + $courierB64 + "';
var IMG_SCHOLAR_SHEET = 'data:image/jpeg;base64," + $scholarB64 + "';
var IMG_FALLOUT_CUT  = 'data:image/jpeg;base64," + $falloutCutB64 + "';"

$marker = "var IMG_DESERT"
$html   = $html.Replace($marker, $newVars + [System.Environment]::NewLine + $marker)

[System.IO.File]::WriteAllText($htmlPath, $html, [System.Text.Encoding]::UTF8)
Write-Output "All fallout sprites embedded"
