param([ValidateSet('On','Off')][string]$Mode='On')
$rain='C:\Program Files\Rainmeter\Rainmeter.exe'
if(!(Test-Path $rain)){return}
if($Mode -eq 'On'){if(Get-Process Rainmeter -ErrorAction SilentlyContinue){& $rain '!DeactivateConfig' 'LainOS\DarkAero'}}
else{if(!(Get-Process Rainmeter -ErrorAction SilentlyContinue)){Start-Process $rain; Start-Sleep -Seconds 2}; & $rain '!ActivateConfig' 'LainOS\DarkAero' 'System.ini'}
