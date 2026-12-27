#!/bin/sh
# P&A Patch SSH banner
if grep -q "$(printf '\r')" "$0" 2>/dev/null; then
    sed -i 's/\r$//' "$0" 2>/dev/null
    exec sh "$0" "$@"
fi

OWRT_VER="OpenWrt"
[ -f /etc/openwrt_release ] && . /etc/openwrt_release
OWRT_VER="${DISTRIB_DESCRIPTION:-${DISTRIB_RELEASE:-OpenWrt}}"

clean_dev() {
    printf '%s' "$1" | tr -d '\r\n' | tr -cd 'A-Za-z0-9._+ -' \
        | sed 's/^ *//;s/ *$//' | sed 's/^[Qq][Uu][Ee][Cc][Tt][Ee][Ll] //' | cut -c1-20
}

mod_family() {
    case "$1" in
        *EM060K*) echo EM060K ;; *EM05*) echo EM05 ;; *EM06*) echo EM06 ;;
        *EM120*) echo EM120 ;; *EM160*) echo EM160 ;; *EM12*) echo EM12 ;;
        *RM500*) echo RM500 ;; *RM520*) echo RM520 ;; *EP06*) echo EP06 ;;
        *EC20*) echo EC20 ;; *EC21*) echo EC21 ;; *EC25*) echo EC25 ;;
        *EG25*) echo EG25 ;; *EG91*) echo EG91 ;; *EG95*) echo EG95 ;;
    esac
}

mod_rev() {
    case "$1" in
        EM05|EM06|EM060K|EM12|EM120|EM160|RM500|RM520) echo V2 ;;
        EC20|EC21|EC25|EG25|EG91|EG95|EP06) echo V1 ;;
    esac
}

REV=""
if [ -n "${PAP_DEV_REV:-}" ]; then
    REV="$PAP_DEV_REV"
else
    art=""
    if [ -n "${PAP_DEV_ART:-}" ] && [ -r "${PAP_DEV_ART:-}" ]; then
        art="$PAP_DEV_ART"
    else
        art="/dev/$(awk '$4=="\"art\"" {sub(":","",$1); print $1}' /proc/mtd 2>/dev/null)"
    fi
    if [ -r "$art" ]; then
        mark="$(dd if="$art" bs=1 skip=20480 count=2 2>/dev/null | busybox hexdump -v -e '1/1 "%02x"')"
        [ -n "$mark" ] && { [ "$mark" = 4408 ] && REV=V2 || REV=V1; }
    fi
fi

MODULE=""; FAM=""
if [ -n "${PAP_DEV_MODULE:-}" ]; then
    MODULE="$(clean_dev "$PAP_DEV_MODULE")"
    FAM="$(mod_family "$MODULE")"
else
    usb="$(cat /proc/device-tree/gl_hw/build-in-modem 2>/dev/null | tr -d '\0')"
    for d in ${usb:+/sys/bus/usb/devices/$usb} /sys/bus/usb/devices/*; do
        [ "$(cat "$d/idVendor" 2>/dev/null)" = 2c7c ] || continue
        MODULE="$(clean_dev "$(cat "$d/product" 2>/dev/null)")"
        FAM="$(mod_family "$MODULE")"
        [ -n "$FAM" ] && break
        MODULE=""
    done
fi
[ -z "$REV" ] && REV="$(mod_rev "$FAM")"

case "$REV" in
    V2) DEVICE_MODEL="GL-E750V2 / Mudi" ;;
    V1) DEVICE_MODEL="GL-E750 / Mudi" ;;
    *)  DEVICE_MODEL="GL-E750 / GL-E750V2 / Mudi" ;;
esac
if [ -n "$MODULE" ]; then DEVICE_LINE="$DEVICE_MODEL (Quectel $MODULE)"; else DEVICE_LINE="$DEVICE_MODEL"; fi

[ -f /etc/pap_version ] && . /etc/pap_version 2>/dev/null
VER="${version:-3.1.1}"
MODE="${mode:-branded}"
BUILD="${build:-27-DEC-2026}"
case "$BUILD" in
    20??-??-??)
        y="${BUILD%%-*}"; r="${BUILD#*-}"; m="${r%%-*}"; d="${r#*-}"
        case "$m" in
            01) mm=JAN ;; 02) mm=FEB ;; 03) mm=MAR ;; 04) mm=APR ;;
            05) mm=MAY ;; 06) mm=JUN ;; 07) mm=JUL ;; 08) mm=AUG ;;
            09) mm=SEP ;; 10) mm=OCT ;; 11) mm=NOV ;; 12) mm=DEC ;; *) mm="" ;;
        esac
        [ -n "$mm" ] && BUILD="${d}-${mm}-${y}"
        ;;
esac

cat <<EOF > /etc/banner
================================================================
CyberFantomo Security Technologies :: Privacy & Anonymity Patch
Version: ${VER} [${BUILD}] | ${DEVICE_LINE}
Web: cbf.st | codeberg.org/cbfst/pr-pap | github.com/cbfst/pr-pap
================================================================
   ____ ____  _____       _    _   _  ___  _   _  _  _    ____
  / ___| __ )|  ___|     / \  | \ | |/ _ \| \ | || || |  / ___|
 | |   |  _ \| |_       / _ \ |  \| | | | |  \| || || |_| | __
 | |___| |_) |  _|     / ___ \| |\  | |_| | |\  ||__   _| |_| |
  \____|____/|_|      /_/   \_\_| \_|\___/|_| \_|   |_|  \____|

================================================================
[+] OPENWRT:  ${OWRT_VER}
[+] MODE:     RANDOMIZED / SPOOFED / HARDENED
================================================================
EOF
