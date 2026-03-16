$htmlPath = 'c:\Users\numar\Downloads\4yearanniversary!\index.html'
$html     = [System.IO.File]::ReadAllText($htmlPath, [System.Text.Encoding]::UTF8)
$desertB64 = [System.IO.File]::ReadAllText('c:\Users\numar\Downloads\4yearanniversary!\pictures\dessert_b64.txt').Trim()

$marker      = "var IMG_CAR"
$replacement = "var IMG_DESERT  = 'data:image/png;base64," + $desertB64 + "';" + [System.Environment]::NewLine + "var IMG_CAR"

$html = $html.Replace($marker, $replacement)
[System.IO.File]::WriteAllText($htmlPath, $html, [System.Text.Encoding]::UTF8)
Write-Output "IMG_DESERT embedded"
