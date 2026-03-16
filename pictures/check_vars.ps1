$lines = [System.IO.File]::ReadAllLines('c:\Users\numar\Downloads\4yearanniversary!\index.html')
for ($i = 1453; $i -lt 1465; $i++) {
    $l = $lines[$i]
    if ($l.Length -gt 120) { $l = $l.Substring(0, 120) + '...' }
    Write-Output ("Line " + ($i+1) + ": " + $l)
}
