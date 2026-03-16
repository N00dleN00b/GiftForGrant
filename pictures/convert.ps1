$base = 'c:\Users\numar\Downloads\4yearanniversary!\pictures\'
$files = @('car','cat','pothole','trash','cornbackgorund','chicagobackground')
foreach ($f in $files) {
    $src = $base + $f + '.jpg'
    $dst = $base + $f + '_b64.txt'
    $bytes = [System.IO.File]::ReadAllBytes($src)
    $b64 = [System.Convert]::ToBase64String($bytes)
    [System.IO.File]::WriteAllText($dst, $b64)
    Write-Output ($f + ': ' + $b64.Length + ' chars')
}
