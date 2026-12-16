#!/bin/sh
# P&A Patch — decrypt and run installer
set -u
LANG_CODE=""
FORCE=0
REBOOT0=0
EXTRA=""
for a in "$@"; do
    case "$a" in
        --lang=*) LANG_CODE="${a#*=}" ;;
        --reinstall|--force) FORCE=1 ;;
        --upgrade) EXTRA="$EXTRA --upgrade" ;;
        --no-reboot) REBOOT0=1 ;;
    esac
done

ENCRYPTED_SCRIPT="${1:-encrypted_installer.txt}"
[ -f "$ENCRYPTED_SCRIPT" ] || ENCRYPTED_SCRIPT="encrypted_installer.txt"

printf '\033[1;32mКлюч доступа (ввод может не отображаться) / Access key (input may be hidden): \033[0m'
# Ввод не показываем, если есть stty; иначе читаем как обычно.
STTY_OFF=0
if command -v stty >/dev/null 2>&1 && stty -echo 2>/dev/null; then
    STTY_OFF=1
fi
read -r encryption_password
[ "$STTY_OFF" -eq 1 ] && stty echo 2>/dev/null
echo

OUT=/tmp/.pap_installer.$$
if openssl enc -aes-256-cbc -a -d -pbkdf2 -k "$encryption_password" < "$ENCRYPTED_SCRIPT" > "$OUT" 2>/dev/null && [ -s "$OUT" ]; then
    chmod +x "$OUT"
    [ "$FORCE" -eq 1 ] && EXTRA="$EXTRA --reinstall"
    [ "$REBOOT0" -eq 1 ] && EXTRA="$EXTRA --no-reboot"
    if [ -n "$LANG_CODE" ]; then
        sh "$OUT" --lang="$LANG_CODE" $EXTRA
    else
        sh "$OUT" $EXTRA
    fi
    rc=$?
    rm -f "$OUT"
    exit $rc
fi
printf '\033[1;31mОшибка расшифровки. Проверьте ключ доступа.\033[0m\n'
printf '\033[1;31mDecryption failed. Check the access key.\033[0m\n'
rm -f "$OUT"
exit 1
 