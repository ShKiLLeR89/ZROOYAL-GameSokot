@echo off
chcp 65001 >nul
cd /d "%~dp0"
title Sokoot - server (close this window to stop)
echo.
echo  Sokoot is starting on http://localhost:8765/sokoot.html
echo  Do NOT close this window while playing.
echo.
start "" cmd /c "timeout /t 2 >nul & start http://localhost:8765/sokoot.html"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$l=New-Object Net.HttpListener;$l.Prefixes.Add('http://localhost:8765/');$l.Start();$root=(Get-Location).Path;while($l.IsListening){$c=$l.GetContext();$p=[Uri]::UnescapeDataString($c.Request.Url.LocalPath).TrimStart('/');if($p -eq ''){$p='sokoot.html'};$f=Join-Path $root ([IO.Path]::GetFileName($p));if(Test-Path $f -PathType Leaf){$b=[IO.File]::ReadAllBytes($f);$c.Response.ContentType='text/html; charset=utf-8';$c.Response.ContentLength64=$b.Length;$c.Response.OutputStream.Write($b,0,$b.Length)}else{$c.Response.StatusCode=404};$c.Response.Close()}"
