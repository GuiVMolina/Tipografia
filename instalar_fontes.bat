@echo off
setlocal enabledelayedexpansion

:: Definição de códigos de cores ANSI
set "cyan=[36m"
set "green=[32m"
set "yellow=[33m"
set "reset=[0m"

echo %cyan%==========================================%reset%
echo %cyan%    INSTALADOR DE FONTES: TIPOGRAFIAS     %reset%
echo %cyan%==========================================%reset%
echo.

:: O comando agora foca especificamente na pasta "Tipografias"
:: /r "Tipografias" faz ele começar a busca ali dentro
for /r "Tipografias" %%f in (*.ttf *.otf) do (
    echo %yellow%[Instalando]:%reset% %%~nxf
    
    :: Copia para a pasta do Windows
    copy "%%f" "%SystemRoot%\Fonts" >nul
    
    :: Registra no sistema
    reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Fonts" /v "%%~nxf (TrueType)" /t REG_SZ /d "%%~nxf" /f >nul
)

echo.
echo %green%==========================================%reset%
echo %green%     PROCESSO FINALIZADO COM SUCESSO!     %reset%
echo %green%==========================================%reset%
echo.
pause