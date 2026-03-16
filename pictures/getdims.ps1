Add-Type -AssemblyName System.Drawing
$pics = 'c:\Users\numar\Downloads\4yearanniversary!\pictures\'
$files = @('fullboyfriendprecisionaimsprite.png','fullclumsygfanimation.png','couplecutscenecute.png','falloutoutcouplesmooch.png')
foreach ($f in $files) {
  $img = [System.Drawing.Image]::FromFile($pics + $f)
  Write-Host "$f : $($img.Width) x $($img.Height)"
  $img.Dispose()
}
