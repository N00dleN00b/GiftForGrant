$pics = 'c:\Users\numar\Downloads\4yearanniversary!\pictures\'
$files = @('fullboyfriendprecisionaimsprite.png','fullclumsygfanimation.png','couplecutscenecute.png','falloutoutcouplesmooch.png')
foreach ($f in $files) {
  $size = (Get-Item ($pics + $f)).Length
  Write-Host "$f : $([math]::Round($size/1KB, 1)) KB"
}
