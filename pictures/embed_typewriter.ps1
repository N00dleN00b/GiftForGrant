$htmlPath = 'c:\Users\numar\Downloads\4yearanniversary!\index.html'
$picPath  = 'c:\Users\numar\Downloads\4yearanniversary!\pictures\'
$html     = [System.IO.File]::ReadAllText($htmlPath, [System.Text.Encoding]::UTF8)

function ToB64($file) {
    $bytes = [System.IO.File]::ReadAllBytes($file)
    return [System.Convert]::ToBase64String($bytes)
}

$twOutB64 = ToB64($picPath + 'zoomouttypewriter.png')
$twInB64  = ToB64($picPath + 'zoomintypewriter.png')

$newVars = "var IMG_TYPEWRITER_OUT = 'data:image/png;base64," + $twOutB64 + "';" + [System.Environment]::NewLine + "var IMG_TYPEWRITER_IN  = 'data:image/png;base64," + $twInB64 + "';" + [System.Environment]::NewLine

$marker = "var IMG_ROACH"
$html   = $html.Replace($marker, $newVars + $marker)

[System.IO.File]::WriteAllText($htmlPath, $html, [System.Text.Encoding]::UTF8)
Write-Output "Typewriter images embedded"
