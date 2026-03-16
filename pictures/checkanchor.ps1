$html = 'c:\Users\numar\Downloads\4yearanniversary!\index.html'
$lines = [System.IO.File]::ReadAllLines($html)
for ($i = 1458; $i -le 1465; $i++) {
  $line = $lines[$i]
  if ($line.Length -gt 100) { $line = $line.Substring(0, 100) + '...' }
  Write-Host "Line $($i+1): $line"
}
