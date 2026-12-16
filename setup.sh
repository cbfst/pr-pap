#!/bin/sh
# ==============================================================================
#  Privacy & Anonymity Patch — one-click launcher (Termux / Linux / macOS / iSH)
#  www.cbf.st | github.com/cbfst/pr-pap
# ==============================================================================
#  v3.1.0 [16-DEC-2026]
ROUTER_IP="192.168.8.1"
REPOS="${REPOS:-https://raw.githubusercontent.com/cbfst/pr-pap/main https://codeberg.org/cbfst/pr-pap/raw/branch/main}"
PASS_ARGS=""
for a in "$@"; do
    case "$a" in --reinstall|--upgrade|--no-reboot) PASS_ARGS="$PASS_ARGS $a" ;; esac
done

cleanup() { rm -f "$0" "$HOME/.pap" /tmp/.pap /tmp/setup.sh 2>/dev/null; rm -f setup.sh 2>/dev/null; }
trap cleanup EXIT HUP INT TERM

command -v ssh >/dev/null 2>&1 || {
    command -v pkg >/dev/null 2>&1 && pkg install openssh -y >/dev/null 2>&1
    command -v apk >/dev/null 2>&1 && apk add openssh >/dev/null 2>&1
}
command -v ssh >/dev/null 2>&1 || { printf '\033[41;37;1m[ERROR]\033[0m OpenSSH not found / OpenSSH не найден\n'; exit 1; }

printf '\033[1;34m==============================================================================\033[0m\n'
printf '\033[1;32m Select language / Выберите язык / Selecciona idioma / Sprache wählen:\033[0m\n'
printf '  1) English\n  2) Русский\n  3) Español\n  4) Deutsch\n'
printf '\033[1;34m==============================================================================\033[0m\n'
printf 'Choice [1]: '; read -r LC
case "$LC" in 2) L=ru ;; 3) L=es ;; 4) L=de ;; *) L=en ;; esac

case "$L" in
ru)
 T_T="Privacy & Anonymity Patch | Установщик"
 T_S="Роутеры: GL-E750 / GL-E750V2 (MIPS 24Kc)"
 T_C="Проверка связи с роутером (192.168.8.1)..."
 T_OK="Роутер доступен"
 T_ERR="Роутер 192.168.8.1 недоступен!"
 T_TB="Возможные причины и решение:"
 T_1="1. Вы не подключены к Wi-Fi или LAN роутера."
 T_2="2. На телефоне/ПК включён VPN или прокси."
 T_3="3. Включена мобильная передача данных — выключите."
 T_P="Введите пароль администратора роутера, Enter:"
 T_PH="(ввод скрыт)"
 T_NN="На роутере нет интернета!"
 T_NH="Роутер сам должен быть в сети (WAN, SIM или Wi-Fi)."
 T_NC="Проверка интернета на роутере..."
 T_DNS="DNS на роутере не отвечает"
 T_DNSH="Проверьте настройки WAN и DNS на роутере."
 T_RF="Не удалось скачать файлы установщика"
 T_RH="Проверьте доступ к github.com или codeberg.org и повторите запуск."
 T_AV="доступен"
 T_NAV="недоступен"
 T_SRC="Установка идёт из"
 ;;
es)
 T_T="Privacy & Anonymity Patch | Instalador"
 T_S="Routers: GL-E750 / GL-E750V2 (MIPS 24Kc)"
 T_C="Comprobando conexión con el router (192.168.8.1)..."
 T_OK="Router disponible"
 T_ERR="¡Router 192.168.8.1 no responde!"
 T_TB="Posibles causas:"
 T_1="1. Sin conexión a la Wi-Fi o LAN del router."
 T_2="2. VPN o proxy activo en el teléfono/PC."
 T_3="3. Datos móviles activos — desactívelos."
 T_P="Contraseña del panel de administración, Enter:"
 T_PH="(entrada oculta)"
 T_NN="¡El router no tiene Internet!"
 T_NH="El router debe tener Internet (cable WAN, SIM o Wi-Fi)."
 T_NC="Comprobando Internet en el router..."
 T_DNS="El DNS del router no responde"
 T_DNSH="Revise el WAN y el DNS en el router."
 T_RF="No se pudieron descargar los archivos"
 T_RH="Compruebe el acceso a github.com o codeberg.org y reintente."
 T_AV="disponible"
 T_NAV="no disponible"
 T_SRC="Instalando desde"
 ;;
de)
 T_T="Privacy & Anonymity Patch | Installer"
 T_S="Router: GL-E750 / GL-E750V2 (MIPS 24Kc)"
 T_C="Prüfe Verbindung zum Router (192.168.8.1)..."
 T_OK="Router erreichbar"
 T_ERR="Router 192.168.8.1 nicht erreichbar!"
 T_TB="Mögliche Ursachen:"
 T_1="1. Keine Wi-Fi- oder LAN-Verbindung zum Router."
 T_2="2. VPN oder Proxy auf Smartphone/PC aktiv."
 T_3="3. Mobile Daten aktiv — bitte deaktivieren."
 T_P="Router-Admin-Passwort, Enter:"
 T_PH="(Eingabe verborgen)"
 T_NN="Der Router hat kein Internet!"
 T_NH="Der Router selbst braucht Internet (WAN, SIM oder WLAN)."
 T_NC="Prüfe Internet am Router..."
 T_DNS="DNS am Router antwortet nicht"
 T_DNSH="Prüfen Sie WAN und DNS am Router."
 T_RF="Installationsdateien konnten nicht geladen werden"
 T_RH="Prüfen Sie den Zugriff auf github.com oder codeberg.org und starten Sie erneut."
 T_AV="verfügbar"
 T_NAV="nicht verfügbar"
 T_SRC="Installation von"
 ;;
*)
 T_T="Privacy & Anonymity Patch | Installer"
 T_S="Target: GL-E750 / GL-E750V2 (MIPS 24Kc)"
 T_C="Checking router connectivity (192.168.8.1)..."
 T_OK="Router is reachable"
 T_ERR="Router 192.168.8.1 is unreachable!"
 T_TB="Possible causes:"
 T_1="1. You are not connected to the router Wi-Fi or LAN."
 T_2="2. VPN or proxy is active on your phone/PC."
 T_3="3. Mobile data is active — turn it off."
 T_P="Enter router admin password and press Enter:"
 T_PH="(input is hidden)"
 T_NN="The router has no Internet connection!"
 T_NH="The router itself must be online (WAN, SIM or Wi-Fi)."
 T_NC="Checking Internet on the router..."
 T_DNS="DNS on the router does not respond"
 T_DNSH="Check the WAN and DNS settings on the router."
 T_RF="Could not download the installer files"
 T_RH="Check access to github.com or codeberg.org and run again."
 T_AV="available"
 T_NAV="unavailable"
 T_SRC="Installing from"
 ;;
esac

printf '\033[1;34m==============================================================================\033[0m\n'
printf '\033[1;32m CyberFantomo Security Technologies :: %s\033[0m\n' "$T_T"
printf '\033[1;38;5;208m %s\033[0m\n' "$T_S"
printf '\033[1;34m==============================================================================\033[0m\n\n'

printf '\033[1;33m[...] %s\033[0m\n' "$T_C"
ONLINE=0
if command -v curl >/dev/null 2>&1; then
    curl -s -m 2 "http://${ROUTER_IP}/" >/dev/null 2>&1 && ONLINE=1
elif command -v wget >/dev/null 2>&1; then
    wget -q -T 2 -O /dev/null "http://${ROUTER_IP}/" >/dev/null 2>&1 && ONLINE=1
fi
if [ "$ONLINE" -eq 0 ]; then
    SC="$(ssh -o BatchMode=yes -o ConnectTimeout=2 -o StrictHostKeyChecking=accept-new root@"$ROUTER_IP" exit 2>&1)"; SRC=$?
    { [ "$SRC" -eq 0 ] || echo "$SC" | grep -qi 'Permission denied\|Identification'; } && ONLINE=1
fi
if [ "$ONLINE" -eq 0 ]; then
    printf '\n\033[41;37;1m[ERROR]\033[0m \033[1;31m%s\033[0m\n' "$T_ERR"
    printf '\033[1;33m%s\033[0m\n  %s\n  %s\n  %s\n' "$T_TB" "$T_1" "$T_2" "$T_3"
    exit 1
fi
printf '\033[1;32m[OK] %s\033[0m\n\n' "$T_OK"

printf '\033[1;37m%s\033[0m\n\033[1;33m%s\033[0m\n' "$T_P" "$T_PH"

mkdir -p "$HOME/.ssh" 2>/dev/null; touch "$HOME/.ssh/known_hosts" 2>/dev/null
ssh-keygen -R "$ROUTER_IP" >/dev/null 2>&1

Q="$PASS_ARGS"
# The router itself must be online before anything is downloaded: report it in
# words instead of a wall of uclient-fetch errors.
NETCHECK="printf '\\n\\033[1;33m[...] %s\\033[0m\\n' \"$T_NC\"; ok=0; for h in 1.1.1.1 8.8.8.8 9.9.9.9 208.67.222.222 77.88.8.8 114.114.114.114 223.5.5.5 8.8.4.4 1.0.0.1 149.112.112.112; do ping -c1 -W2 \"\$h\" >/dev/null 2>&1 && { ok=1; break; }; done; if [ \"\$ok\" -eq 0 ]; then printf '\\n\\033[41;37;1m[ERROR]\\033[0m \\033[1;31m%s\\033[0m\\n' \"$T_NN\"; printf '\\033[1;33m%s\\033[0m\\n\\n' \"$T_NH\"; exit 111; fi; if command -v nslookup >/dev/null 2>&1; then nslookup github.com >/dev/null 2>&1 || nslookup codeberg.org >/dev/null 2>&1 || nslookup openwrt.org >/dev/null 2>&1 || { printf '\\n\\033[41;37;1m[ERROR]\\033[0m \\033[1;31m%s\\033[0m\\n' \"$T_DNS\"; printf '\\033[1;33m%s\\033[0m\\n\\n' \"$T_DNSH\"; exit 111; }; fi; "
# Зеркала: проверка доступности на роутере и понятные строки вместо ошибок.
MCHECK="src=; for h in $REPOS; do n=Codeberg; case \"\$h\" in *github*) n=GitHub ;; esac; if uclient-fetch -4 -T 6 --no-check-certificate -q -O /dev/null \"\$h/VERSION\" 2>/dev/null || wget --no-check-certificate -q -T 6 -O /dev/null \"\$h/VERSION\" 2>/dev/null; then printf '\\033[32m[✓]\\033[0m %s: %s\\n' \"\$n\" \"$T_AV\"; [ -n \"\$src\" ] || src=\"\$h\"; else printf '\\033[31m[✗]\\033[0m %s: %s\\n' \"\$n\" \"$T_NAV\"; fi; done; if [ -z \"\$src\" ]; then printf '\\n\\033[41;37;1m[ERROR]\\033[0m \\033[1;31m%s\\033[0m\\n' \"$T_RF\"; printf '\\033[1;33m%s\\033[0m\\n\\n' \"$T_RH\"; exit 111; fi; printf '\\033[1;32m%s %s >>>>>\\033[0m\\n\\n' \"$T_SRC\" \"\$(echo \"\$src\" | sed 's#.*github.*#GitHub#; s#.*codeberg.*#Codeberg#')\";"
REMOTE="cd /tmp; $NETCHECK $MCHECK for h in $REPOS; do for i in 1 2 3 4 5; do uclient-fetch -qO decrypt_installer.sh \$h/decrypt_installer.sh 2>/dev/null || wget --no-check-certificate -qO decrypt_installer.sh \$h/decrypt_installer.sh 2>/dev/null; grep -q 'decrypt and run installer' decrypt_installer.sh 2>/dev/null && break; rm -f decrypt_installer.sh; sleep 2; done; grep -q 'decrypt and run installer' decrypt_installer.sh 2>/dev/null && break; done; for h in $REPOS; do for i in 1 2 3 4 5; do uclient-fetch -qO encrypted_installer.txt \$h/encrypted_installer.txt 2>/dev/null || wget --no-check-certificate -qO encrypted_installer.txt \$h/encrypted_installer.txt 2>/dev/null; grep -q '^U2FsdGVkX1' encrypted_installer.txt 2>/dev/null && break; rm -f encrypted_installer.txt; sleep 2; done; grep -q '^U2FsdGVkX1' encrypted_installer.txt 2>/dev/null && break; done; if ! grep -q 'decrypt and run installer' decrypt_installer.sh 2>/dev/null || ! grep -q '^U2FsdGVkX1' encrypted_installer.txt 2>/dev/null; then printf '\\n\\033[41;37;1m[ERROR]\\033[0m \\033[1;31m%s\\033[0m\\n' \"$T_RF\"; printf '\\033[1;33m%s\\033[0m\\n\\n' \"$T_RH\"; exit 111; fi; tr -d '\r' < decrypt_installer.sh > .d && mv -f .d decrypt_installer.sh; chmod +x decrypt_installer.sh; PAP_MIRRORS=\"$REPOS\" ash decrypt_installer.sh --lang=$L$Q"
ssh -tt -o StrictHostKeyChecking=accept-new root@"$ROUTER_IP" "$REMOTE"
cleanup
 