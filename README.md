# Privacy & Anonymity Patch 🛡️

[**<u>English</u>**](README.md) | [Русский](README.ru_RU.md) | [Español](README.es_ES.md) | [Deutsch](README.de_DE.md)

### Privacy & Anonymity Patch v3.0.0 [16-DEC-2026]

[CHANGELOG — version history](CHANGELOG.md)

Privacy & Anonymity Patch is a software package designed to enhance anonymity, prevent tracking and block forensic analysis of the portable 4G Wi-Fi router CBF Anon4G+ (GL-E750 / GL-E750V2, Mudi).

CBF Anon4G+ router features with P&A Patch v3.0.0 [12.2026]:

🕵️ Smart Device Randomization — a new level of privacy. The router masquerades as a smartphone and randomizes data with each reboot:

- Hostname
- Manufacturer
- Model
- Architecture (CPU)
- Target Platform
- MAC address
- BSSID addresses

Not only the hostname changes, as it was in Privacy & Anonymity Patch v2 (Huawei-*******), but also other parameters corresponding to more than 50 models of various smartphones (iPhone, Samsung, Google). All parameters — hostname, manufacturer, model, architecture and platform — are coordinated with each other to enhance confidentiality and randomly change with each reboot.

☠️ Smart IMEI Randomization — a new level of anonymity; the router masquerades as a smartphone and is launched manually when the switch is activated:

- Generates a new IMEI fully compliant with smartphone standards
- Displays the old and new IMEI on screen for convenient comparison and change confirmation (works only on versions 4.3.17 — 4.3.26)

🛡️ Advanced Privacy & Security — a set of measures to enhance privacy and security on the network, working continuously:

- TTL (Time To Live) is fixed at 64 (the standard for iOS and Android), allowing simulation of smartphone traffic to bypass provider restrictions.
- The GPS receiver and telemetry are disabled to reduce the amount of collected data and make location determination difficult.
- Network connection logs are cleared on every reboot, removing information about all connected devices (MAC addresses, IP addresses, etc.).

🌐 IronUpdate — unstoppable opkg updates on GL.iNet routers with poor connectivity and unreachable domains.

---

## 📊 Compatibility

The P&A Patch v3.0.0 package is compatible with firmware for GL-E750 and GL-E750V2 (Mudi) routers of the following versions: 4.3.8 (2023-09-19), 4.3.9 (2024-02-02), 4.3.12 (2024-04-10), 4.3.17 (2024-06-07), 4.3.18 (2024-08-23), 4.3.19 (2024-09-06), 4.3.26 (2025-04-08). Download them [HERE](https://dl.gl-inet.com/router/e750/stable).

Versions 4.3.19 and 4.3.26 support eSIM on GL-E750V2 via a physical [eSIM adapter](https://store-eu.gl-inet.com/products/esim-experience-seamless-connectivity-with-gl-inet-esim).

⚠️ Important: Smart IMEI Randomization works only on routers with specific chipsets:
   - GL-E750: only with the Quectel EP06-E/A chip
   - GL-E750V2: only with the Quectel EM060K chip
   - [How to check if your router is GL-E750 or GL-E750V2](https://cyberfantomo.org/gl-e750-version-check)

---

🚧 Warning: some features may work incorrectly or unstably. Manually verify critical operations, such as changing the IMEI, directly in the router's admin panel. Make sure the IMEI has indeed changed before installing a new SIM card.

---

## ⁉️ [Frequently Asked Questions (English)](https://cyberfantomo.org/faq_anon4g_en) | [Часто задаваемые вопросы (Русский)](https://cyberfantomo.org/faq_anon4g_ru)

---

## 🚀 Quick Start

Choose one of the two installation methods. **Method 1** is recommended — it is fully automatic and requires no manual connection to the router console.

### Method 1: Automatic Launcher (Recommended)

#### 💻 For Windows Users (7 / 8 / 10 / 11)

A ready-made automation package is available for Windows. Download the official bat script and run it with a double-click, then follow the on-screen prompts.

[![Download One-Click Installer](https://img.shields.io/badge/Download-One--Click%20Installer-green?style=for-the-badge&logo=windows)](https://github.com/cbfst/pr-pap/raw/main/pap-oneclick-installer.bat)

#### 📱 For Unix Systems and Smartphones

**Android [(Termux)](https://play.google.com/store/apps/details?id=com.termux) / Linux (Terminal) / macOS (Terminal):**

```bash
curl -fsSL https://raw.githubusercontent.com/cbfst/pr-pap/main/setup.sh | tr -d '\r' > /tmp/.pap && [ -s /tmp/.pap ] && sh /tmp/.pap
```

**iOS [(iSH App)](https://apps.apple.com/us/app/ish-shell/id1436902243):**

```bash
wget -qO- https://raw.githubusercontent.com/cbfst/pr-pap/main/setup.sh | tr -d '\r' > /tmp/.pap && [ -s /tmp/.pap ] && sh /tmp/.pap
```

---

### Managing the patch after install

After installation the `pap` command is available (open the menu over SSH):

```text
======================================================================
CyberFantomo Security Technologies :: Privacy & Anonymity Patch
Version: 3.0.0 [16-DEC-2026] | GL-E750V2 / Mudi
Web: cbf.st | codeberg.org/cbfst/pr-pap | github.com/cbfst/pr-pap
======================================================================

[✓] Randomization enabled
[✓] The router's unique IDs change on every reboot

[1] Disable Privacy & Anonymity..... [enabled]
[2] Language........................... [EN]
[3] Router IDs
[4] IMEI management
[5] Update
[6] Status
[7] Remove

---------------------
[r] Reboot | [0] Exit
---------------------
```

The Update item checks the depersonalized license fingerprint and the repository version, and reinstalls in one step.

The factory IMEI is optional and set with `pap --set-factory-imei <15 digits>`.

IMEI submenu: a new number now, a new one every boot, or a manual number, which is kept until the mode changes.

---

### Method 2: Direct Installation via SSH on the Router

Log into the router over SSH, then paste this command:

```bash
wget -O /tmp/.pap https://raw.githubusercontent.com/cbfst/pr-pap/main/encrypted_installer.txt && tr -d '\r' < /tmp/.pap > /tmp/.p2 && mv -f /tmp/.p2 /tmp/.pap && ash /tmp/.pap
```

Flags: `--lang=en|ru|es|de`, `--reinstall`, `--no-reboot`.

If P&A Patch is already installed, the installer stops before any update. Use `--reinstall` to reinstall.

---

⚠️ Warning: in some countries changing the IMEI is illegal and may be punishable by fines or criminal prosecution. Examples include Belarus, the United Kingdom, Kazakhstan, Latvia and others. Before using this feature, check your local laws — you assume all risks and bear full responsibility for your actions.

---

## 📄 Terms, acquisition and activation of P&A Patch

1. Support is provided only to holders of an active subscription.
2. Subscription type: lifetime.
3. Compatibility: GL-E750 / GL-E750V2 (Mudi) with firmware versions 4.3.8 — 4.3.26.
4. Attempts to crack, decrypt or distribute the decrypted installer constitute copyright infringement.
5. Modification of installed components is permitted at the user's own risk and voids eligibility for technical support.
6. Activation process
   - To receive the password, pay for the subscription through technical support and send your router's factory MAC address.
   - The MAC address is needed to register the router in the lifetime subscription database.
   - The MAC address is converted into a one-way cryptographic fingerprint (HMAC-SHA256 with a private key). Only the fingerprint is stored, the address itself never enters the database.
   - After installing Privacy & Anonymity Patch the device MAC address changes.
   - We do not monitor your device after installation.

7. Privacy
   - Only a depersonalized license fingerprint derived from the router's factory MAC is needed to check for updates. The MAC itself is never sent.
   - The MAC is read once locally, turned into a one-way fingerprint and compared with the database.
   - The address cannot be recovered from the fingerprint, and the same router always yields the same fingerprint, so the license stays bound to the device permanently.

#### 🛒 For questions about getting a subscription and support, contact us here:

- E-mail:   shop@cyberfantomo.org
- Telegram: [@shop_cyberfantomo](https://t.me/shop_cyberfantomo)
- Jabber:   shop_cyberfantomo@jabb.im (OMEMO)
- Matrix:   shop_cyberfantomo@matrix.org
- Simplex:  https://smp18.simplex.im/a#wXfNXcP319FOFs0iz1ulw52oQ3uVxXPEiO2PrUY-YM0
- Session:  051d4ee58c4131ca66f81e51b7e3d763e1cbca916506d53fd9470599b92d561777
- TOX:      76AFEEA3D27E7313E9E8F1B20EB07331B7988A5A6FFFDAC55573E5B938A2C91635C99EE33E16

---

## 🚨 I don't fucking understand anything — I've got a GL-E750 router and I WANT P&A Patch. What do I need to do?

If you don't understand how to get a subscription to P&A Patch, follow these simple steps:

1. What is a subscription?
   - A subscription gives you access to a special password and adds your router to our trusted devices database. (This is needed for installation or reinstallation.)
   - The password is needed to decrypt the script and install P&A Patch on your router. (The subscription is valid for one router only — a new subscription is required for the second.)

2. What should I do?
   - Contact technical support and pay for the subscription.
   - Send technical support your router's factory MAC address.
   - A one-way fingerprint is computed from it and the router is added to the database by that fingerprint. The address itself is not stored.

3. Where can I find my router's MAC address?
   - Here is a [link to instructions](https://cyberfantomo.org/anon4g_getmac_en).

4. What happens next?
   - After you pay for the subscription and the MAC address is verified, we will send you a password to decrypt the script.
   - It is the same password for accessing the installation and the full functionality of P&A Patch.

5. If I reset my router to factory settings, will I be prompted for a password again?
   - No, your router remains in the trusted devices list forever, and you can install P&A Patch without requesting a password again.

## If you still don't understand anything, you don't need to — close this page. 😎

---

## 📜 License

The installer scripts are distributed under the MIT license. The binary package is distributed under its own BSD-3-Clause license, with all copyright notices of the original project preserved.

The full MIT license text is available in the [LICENSE](LICENSE) file. Third-party license texts are available in the [LICENSES](LICENSES) directory and in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## ⚠️ Disclaimer

The software is provided "as is". The authors are not liable for equipment failures caused by flash-memory wear, insufficient power supply or incorrect third-party modifications of the network stack.

GL.iNet is a trademark of GL Technologies (Hong Kong) Limited. P&A Patch is an independent modification by CyberFantomo / CBF.ST, not affiliated with, endorsed by or sponsored by GL.iNet.

## 🎓 Credits

The project is developed and maintained by [CyberFantomo Security Technologies](https://cbf.st).

## 📬 Contact the Team

* **E-mail:** shop@cyberfantomo.org
* **Telegram:** [@shop_cyberfantomo](https://t.me/shop_cyberfantomo)
* **Jabber:** shop_cyberfantomo@jabb.im (OMEMO)
* **Matrix:** shop_cyberfantomo@matrix.org
* **Simplex:** https://smp18.simplex.im/a#wXfNXcP319FOFs0iz1ulw52oQ3uVxXPEiO2PrUY-YM0
* **Session:** 051d4ee58c4131ca66f81e51b7e3d763e1cbca916506d53fd9470599b92d561777
* **TOX:** 76AFEEA3D27E7313E9E8F1B20EB07331B7988A5A6FFFDAC55573E5B938A2C91635C99EE33E16

---

## ☕ Support the project

If our work saved you time or helped you ship something useful, you can support the team:

* **BTC:** `37tNE18Qinzkyg6LQTMDoTGysgQ2QajsJp`
* **XMR:** `89aWEzwwfLJU6SnsNn9MUhQiztdUSPKYjC5TJKrWEAE12RmnNnaegh8jQrmnsynGpXBEqEZAQjGEFPkpF4eJ9xh7LjhnQr3`
* **USDT TRC-20:** `TVRfnu7rXCCXe1SyJbeRTCC19a1aptsTEx`
* **TRX:** `TPedCSDS3iKL1PvLqMztGW6axyHQjzNWJR`
* **LTC:** `LQjhe4FWJ3SpHjaLPLz4sq8ppe7ghJbWjT`
* **GRAM (ex-TON):** `UQBtB-0ltjdw11y8S2oXKXGqIBDSbXIc8LbxO7LKHn_goJUn`

---

## 🔄 Related Repositories

- [IronUpdate](https://codeberg.org/cbfst/pr-ironupdate) — an unstoppable one-click solution for recovering opkg and repositories on GL.iNet (OpenWrt) routers. It automatically repairs broken or blocked package feeds, discovers working mirrors, and enables seamless package installation even when the stock manager fails.
- [AutoExtroot](https://codeberg.org/cbfst/pr-tools/#autoextroot) — an unstoppable one-click extroot installer for OpenWrt routers. It expands the router's available system storage using a USB drive or microSD.
- [PassWall v1 installer](https://codeberg.org/cbfst/pr-passwall) — a verified PassWall stack for low-power routers.
 