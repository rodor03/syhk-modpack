@echo off
chcp 65001 >nul
rem Запуск обновления сборки SYHK без задержки: берём номер последнего выпуска
rem и качаем сборку по ссылке именно на него. Такие ссылки GitHub не кэширует.
setlocal
cd /d "%~dp0"
set "REPO=rodor03/syhk-modpack"
set "SHA="
for /f "usebackq delims=" %%s in (`curl.exe -s -m 10 -H "Accept: application/vnd.github.sha" "https://api.github.com/repos/%REPO%/commits/main"`) do set "SHA=%%s"
rem Номер выпуска - ровно 40 знаков 0-9 и a-f. Любой другой ответ значит,
rem что GitHub не ответил как надо: тогда берём обычную ссылку на ветку.
if not defined SHA set "SHA=main"
echo %SHA%| findstr /r /x "[0-9a-f][0-9a-f]*" >nul || set "SHA=main"
if not "%SHA%"=="main" if not "%SHA:~40%"=="" set "SHA=main"
if not "%SHA%"=="main" if "%SHA:~39,1%"=="" set "SHA=main"
echo SYHK: версия сборки %SHA%
"%INST_JAVA%" -jar packwiz-installer-bootstrap.jar "https://raw.githubusercontent.com/%REPO%/%SHA%/pack.toml"
exit /b %ERRORLEVEL%
