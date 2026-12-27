@echo off
chcp 866 > nul
color 0A
title "P&A Patch Installer"
set "ROUTER_IP=192.168.8.1"
set "REPOS=https://raw.githubusercontent.com/cbfst/pr-pap/main https://codeberg.org/cbfst/pr-pap/raw/branch/main"
echo  Version: 3.1.1 ^| P^&A Patch by CBF.ST
set "L=en"
set "C="

echo ==============================================================================
echo  CyberFantomo Security Technologies :: P^&A Patch
echo  CBF Anon4G+ / GL-E750 / GL-E750V2
echo  www.cbf.st ^| github.com/cbfst/pr-pap
echo ==============================================================================
echo.
echo Select language / Выберите язык / Selecciona idioma / Sprache:
echo   1) English
echo   2) Русский
echo   3) Espanol
echo   4) Deutsch
echo ==============================================================================
set /p C=Choice [1]: 
echo.
if "%C%"=="2" goto RU
if "%C%"=="3" goto ES
if "%C%"=="4" goto DE

:EN
set "L=en"
set "T_T=P&A Patch Installer"
set "T_C=Checking router connectivity (%ROUTER_IP%)..."
set "T_OK=Router is reachable"
set "T_P=ENTER ROUTER ADMIN PASSWORD AND PRESS ENTER."
set "T_PH=(input is hidden)"
set "T_ERR=[ERROR] Router %ROUTER_IP% is unreachable!"
set "T_TB=Possible causes:"
set "T_1=1. No connection to router Wi-Fi or LAN."
set "T_2=2. VPN or proxy is active on the PC."
set "T_3=3. Check the network cable or Wi-Fi."
set "T_NN=[ERROR] The router has no Internet connection!"
set "T_NH=The router itself must be online (WAN, SIM or Wi-Fi)."
set "T_SSH=[ERROR] OpenSSH client not found!"
set "T_SSHH=Settings - Apps - Optional Features - OpenSSH Client"
set "T_AV=available"
set "T_NAV=unavailable"
set "T_SRC=Installing from"
goto RUN

:RU
set "L=ru"
set "T_T=P&A Patch | Установщик"
set "T_C=Проверка связи с роутером (%ROUTER_IP%)..."
set "T_OK=Роутер доступен"
set "T_P=ВВЕДИТЕ ПАРОЛЬ АДМИНИСТРАТОРА И НАЖМИТЕ ENTER."
set "T_PH=(ввод скрыт)"
set "T_ERR=[ОШИБКА] Роутер %ROUTER_IP% недоступен!"
set "T_TB=Возможные причины:"
set "T_1=1. Нет подключения к Wi-Fi или LAN роутера."
set "T_2=2. На ПК включён VPN или прокси."
set "T_3=3. Проверьте кабель или Wi-Fi."
set "T_NN=[ОШИБКА] На роутере нет интернета!"
set "T_NH=Роутер сам должен быть в сети (WAN, SIM или Wi-Fi)."
set "T_SSH=[ОШИБКА] Клиент OpenSSH не найден!"
set "T_SSHH=Параметры - Приложения - Дополнительные компоненты - OpenSSH Client"
set "T_AV=доступен"
set "T_NAV=недоступен"
set "T_SRC=Установка идёт из"
goto RUN

:ES
set "L=es"
set "T_T=P&A Patch | Instalador"
set "T_C=Comprobando conexion con el router (%ROUTER_IP%)..."
set "T_OK=Router disponible"
set "T_P=INTRODUZCA LA CONTRASENA DEL PANEL Y PULSE ENTER."
set "T_PH=(entrada oculta)"
set "T_ERR=[ERROR] El router %ROUTER_IP% no responde!"
set "T_TB=Causas posibles:"
set "T_1=1. Sin conexion a la Wi-Fi o LAN del router."
set "T_2=2. VPN o proxy activo en el PC."
set "T_3=3. Compruebe el cable o la Wi-Fi."
set "T_NN=[ERROR] El router no tiene Internet!"
set "T_NH=El router debe tener Internet (WAN, SIM o Wi-Fi)."
set "T_SSH=[ERROR] Cliente OpenSSH no encontrado!"
set "T_SSHH=Configuracion - Aplicaciones - Caracteristicas opcionales - OpenSSH"
set "T_AV=disponible"
set "T_NAV=no disponible"
set "T_SRC=Instalando desde"
goto RUN

:DE
set "L=de"
set "T_T=P&A Patch | Installer"
set "T_C=Pruefe Verbindung zum Router (%ROUTER_IP%)..."
set "T_OK=Router erreichbar"
set "T_P=ADMIN-PASSWORT EINGEBEN UND ENTER DRUECKEN."
set "T_PH=(Eingabe verborgen)"
set "T_ERR=[FEHLER] Router %ROUTER_IP% nicht erreichbar!"
set "T_TB=Moegliche Ursachen:"
set "T_1=1. Keine Verbindung zum WLAN oder LAN."
set "T_2=2. VPN oder Proxy auf dem PC aktiv."
set "T_3=3. Kabel- oder WLAN-Verbindung pruefen."
set "T_NN=[FEHLER] Der Router hat kein Internet!"
set "T_NH=Der Router selbst braucht Internet (WAN, SIM oder WLAN)."
set "T_SSH=[FEHLER] OpenSSH-Client nicht gefunden!"
set "T_SSHH=Einstellungen - Apps - Optionale Features - OpenSSH"
set "T_AV=verfuegbar"
set "T_NAV=nicht verfuegbar"
set "T_SRC=Installation von"
goto RUN

:RUN
where ssh > nul 2>nul
if errorlevel 1 goto NO_SSH
echo [...] %T_C%
powershell -NoProfile -Command "$c=New-Object Net.Sockets.TcpClient; $a=$c.BeginConnect('%ROUTER_IP%',22,$null,$null); if($a.AsyncWaitHandle.WaitOne(3000)){try{$c.EndConnect($a);exit 0}catch{exit 1}}; exit 1" > nul 2>nul
if errorlevel 1 goto NO_ROUTER
echo [OK] %T_OK%
set "GH_OK=1"
set "CB_OK=1"
where powershell >nul 2>nul
if errorlevel 1 goto MIRROR_SKIP
powershell -NoProfile -Command "[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; try{$r=[System.Net.WebRequest]::Create('https://raw.githubusercontent.com/cbfst/pr-pap/main/VERSION');$r.Timeout=6000;$r.Method='HEAD';$x=$r.GetResponse();$x.Close();exit 0}catch{exit 1}" >nul 2>nul
if errorlevel 1 (set "GH_OK=" & echo   [X] GitHub: %T_NAV%) else (echo   [OK] GitHub: %T_AV%)
powershell -NoProfile -Command "[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; try{$r=[System.Net.WebRequest]::Create('https://codeberg.org/cbfst/pr-pap/raw/branch/main/VERSION');$r.Timeout=6000;$r.Method='HEAD';$x=$r.GetResponse();$x.Close();exit 0}catch{exit 1}" >nul 2>nul
if errorlevel 1 (set "CB_OK=" & echo   [X] Codeberg: %T_NAV%) else (echo   [OK] Codeberg: %T_AV%)
if defined GH_OK echo   %T_SRC% GitHub ^>^>^>^>^>
if not defined GH_OK if defined CB_OK echo   %T_SRC% Codeberg ^>^>^>^>^>
:MIRROR_SKIP
echo.
echo %T_P%
echo %T_PH%
echo ==============================================================================
if exist "%USERPROFILE%\.ssh\known_hosts" ssh-keygen -R %ROUTER_IP% > nul 2>nul
ssh -tt -o StrictHostKeyChecking=accept-new root@%ROUTER_IP% "cd /tmp; rm -f .pap_i .pap_d; for h in %REPOS%; do for i in 1 2 3 4 5; do uclient-fetch -qO .pap_d $h/decrypt_installer.sh 2>/dev/null || wget --no-check-certificate -qO .pap_d $h/decrypt_installer.sh 2>/dev/null; grep -q 'decrypt and run installer' .pap_d 2>/dev/null && break; rm -f .pap_d; sleep 2; done; grep -q 'decrypt and run installer' .pap_d 2>/dev/null && break; done; for h in %REPOS%; do for i in 1 2 3 4 5; do uclient-fetch -qO .pap_i $h/encrypted_installer.txt 2>/dev/null || wget --no-check-certificate -qO .pap_i $h/encrypted_installer.txt 2>/dev/null; grep -q '^U2FsdGVkX1' .pap_i 2>/dev/null && break; rm -f .pap_i; sleep 2; done; grep -q '^U2FsdGVkX1' .pap_i 2>/dev/null && break; done; if ! grep -q 'decrypt and run installer' .pap_d 2>/dev/null || ! grep -q '^U2FsdGVkX1' .pap_i 2>/dev/null; then exit 111; fi; tr -d '\r' < .pap_d > .pap_e && mv -f .pap_e .pap_d && chmod +x .pap_d; PAP_MIRRORS='%REPOS%' sh .pap_d .pap_i --lang=%L%"
if %ERRORLEVEL% EQU 111 goto NO_WAN
goto END

:NO_WAN
color 0C
echo.
echo %T_NN%
echo %T_NH%
pause
exit /b 1

:NO_ROUTER
color 0C
echo.
echo %T_ERR%
echo %T_TB%
echo  %T_1%
echo  %T_2%
echo  %T_3%
pause
exit /b 1

:NO_SSH
color 0C
echo.
echo %T_SSH%
echo %T_SSHH%
pause
exit /b 1

:END
echo.
pause
 
