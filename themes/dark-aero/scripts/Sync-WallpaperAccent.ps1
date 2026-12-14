$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Drawing
$cfg=Join-Path $env:USERPROFILE '.config\yasb'
$wall=(Get-ItemProperty 'HKCU:\Control Panel\Desktop').Wallpaper
if(!(Test-Path -LiteralPath $wall -PathType Leaf)){return}
$img=[Drawing.Image]::FromFile($wall)
$mini=New-Object Drawing.Bitmap($img,48,27)
$img.Dispose()
try {
 $rs=0.0;$gs=0.0;$bs=0.0;$total=0.0
 for($y=0;$y -lt $mini.Height;$y++){for($x=0;$x -lt $mini.Width;$x++){
 $c=$mini.GetPixel($x,$y);$max=[math]::Max($c.R,[math]::Max($c.G,$c.B));$min=[math]::Min($c.R,[math]::Min($c.G,$c.B))
 if($max -gt 24 -and $max -lt 245){$weight=1+($max-$min);$rs+=$c.R*$weight;$gs+=$c.G*$weight;$bs+=$c.B*$weight;$total+=$weight}
 }}
 if($total -eq 0){$rgb=@(100,165,210)}else{$rgb=@(($rs/$total),($gs/$total),($bs/$total));$peak=($rgb | Measure-Object -Maximum).Maximum;if($peak -lt 1){$rgb=@(100,165,210)}else{$rgb=@($rgb | ForEach-Object {[int][math]::Min(255,[math]::Round(35+$_*175/$peak))})}}
 $soft=@($rgb | ForEach-Object {[int][math]::Round($_*.70+255*.30)})
 $pale=@($rgb | ForEach-Object {[int][math]::Round($_*.35+255*.65)})
 $value=@(':root {',"    --aero-accent: rgb($($rgb -join ', '));","    --aero-accent-soft: rgb($($soft -join ', '));","    --aero-accent-pale: rgb($($pale -join ', '));",'}') -join [Environment]::NewLine
 $path=Join-Path $cfg 'dark-aero-colors.css'
 if(!(Test-Path $path) -or [IO.File]::ReadAllText($path) -ne $value){[IO.File]::WriteAllText($path,$value,(New-Object System.Text.UTF8Encoding($false)))}
 'ACCENT='+($rgb -join ',')
}finally{$mini.Dispose()}
