# Privacy & Anonymity Patch 🛡️

[English](README.md) | [Русский](README.ru_RU.md) | [Español](README.es_ES.md) | [**<u>Deutsch</u>**](README.de_DE.md)

> [!IMPORTANT]
> **P&A Patch ist kostenpflichtige Software.** Für die Installation ist ein Zugangsschlüssel erforderlich. Ohne gültige Lizenz startet der Installer nicht.

**Lizenz:** kostenpflichtig, lifetime, ein Router. Der Zugangsschlüssel ist an die Werk-MAC-Adresse des Routers gebunden und wird nach der Zahlung ausgegeben. [Bedingungen und Aktivierung](#license-terms).


### Privacy & Anonymity Patch v3.1.1 [27-DEC-2026]

[CHANGELOG — Versionsverlauf](CHANGELOG.md)

Privacy & Anonymity Patch ist ein Softwarepaket, das die Anonymität erhöht, die Nachverfolgung erschwert und die forensische Analyse des tragbaren 4G-Wi‑Fi-Routers CBF Anon4G+ (GL‑E750 / GL‑E750V2, Mudi) blockiert.

Funktionen des Routers CBF Anon4G+ mit P&A Patch v3.1.1 [12.2026]:

🕵️ Smart Device Randomization — eine neue Stufe der Privatsphäre. Der Router tarnt sich als Smartphone und randomisiert die Daten bei jedem Neustart:

- Hostname
- Hersteller
- Modell
- Architektur (CPU)
- Zielplattform
- MAC-Adresse
- BSSID-Adressen

Es ändert sich nicht mehr nur der Hostname wie in Privacy & Anonymity Patch v2 (Huawei-*******), sondern auch andere Parameter, die zu mehr als 50 Smartphone-Modellen (iPhone, Samsung, Google) passen. Alle Parameter — Hostname, Hersteller, Modell, Architektur und Plattform — werden aufeinander abgestimmt und ändern sich bei jedem Neustart zufällig.

☠️ Smart IMEI Randomization — eine neue Stufe der Anonymität; der Router tarnt sich als Smartphone und wird manuell über den Schalter gestartet:

- Erzeugt eine neue IMEI, die den Smartphone-Standards vollständig entspricht
- Zeigt die alte und die neue IMEI auf dem Bildschirm zum Vergleich und zur Bestätigung (nur auf Versionen 4.3.17 — 4.3.26)

🛡️ Advanced Privacy & Security — ein Bündel dauerhaft wirkender Maßnahmen für mehr Privatsphäre und Sicherheit im Netz:

- TTL (Time To Live) steht standardmäßig auf 64 (Standard für iOS und Android) und lässt sich auf 128, einen eigenen Wert oder aus umstellen, um Smartphone-Verkehr zu simulieren und Anbietersperren zu umgehen.
- GPS-Empfänger und Telemetrie sind deaktiviert, um weniger Daten zu sammeln und die Ortung zu erschweren.
- Verbindungsprotokolle werden bei jedem Neustart gelöscht, sodass Informationen über alle verbundenen Geräte (MAC-, IP-Adressen usw.) verschwinden.

🌐 [IronUpdate](https://codeberg.org/cbfst/pr-ironupdate) — unstoppable opkg-Updates auf GL.iNet-Routern bei schlechter Konnektivität und nicht erreichbaren Domänen.

---

### Verwaltung nach der Installation

Nach der Installation steht der Befehl `pap` bereit (Menü über SSH):

<p align="center">
  <img src="docs/menu-main-de.png" width="49%" alt="pap Hauptmenü">
  <img src="docs/menu-imei-de.png" width="49%" alt="IMEI-Verwaltungsmenü">
</p>

Jedes Untermenü hat dieselbe untere Zeile: `[r] Neustart | [esc] Zurück | [0] Beenden`. `esc` führt ins Hauptmenü zurück, `0` beendet. `INFO:` steht immer zuletzt, nach der Tastenzeile.

Der Punkt Aktualisierung prüft den anonymisierten Lizenz-Fingerabdruck und die Repository-Version und installiert in einem Schritt neu.

Die Werk-IMEI ist optional und wird mit `pap --set-factory-imei <15 Ziffern>` gesetzt.

IMEI-Untermenü: Der Modus steht in der Kopfzeile — ändert sich bei jedem Start oder fest. `[1]` ändert die Nummer einmalig und lässt den Modus unberührt, `[3]` schreibt die aktuelle Nummer fest, ohne sie zu ändern; manuelle Eingabe und Zurücksetzen sind eigene Punkte. Das Abschalten von P&A schreibt die Nummer fest.

Die ID-Tabelle hat eine optionale dritte Spalte mit den früheren Werten, umschaltbar mit `[p]` auf demselben Bildschirm.

TTL-Untermenü: 64, 128, anderer Wert oder aus — die Regel gilt nur für IPv4 und wird mit P&A entfernt.

---

## 📊 Kompatibilität

Das Paket P&A Patch v3.1.1 ist mit der Firmware der Router GL-E750 und GL-E750V2 (Mudi) in folgenden Versionen kompatibel: 4.3.8 (2023-09-19), 4.3.9 (2024-02-02), 4.3.12 (2024-04-10), 4.3.17 (2024-06-07), 4.3.18 (2024-08-23), 4.3.19 (2024-09-06), 4.3.26 (2025-04-08). Download [HIER](https://dl.gl-inet.com/router/e750/stable).

Die Versionen 4.3.19 und 4.3.26 unterstützen eSIM auf GL-E750V2 über einen physischen [eSIM-Adapter](https://store-eu.gl-inet.com/products/esim-experience-seamless-connectivity-with-gl-inet-esim).

⚠️ Wichtig: Smart IMEI Randomization funktioniert nur auf Routern mit bestimmten Chipsätzen:
   - GL-E750: nur mit dem Chip Quectel EP06-E/A
   - GL-E750V2: nur mit dem Chip Quectel EM060K
   - [So prüfen Sie, ob Ihr Router GL-E750 oder GL-E750V2 ist](https://cyberfantomo.org/gl-e750-version-check)

---

🚧 Achtung: Einige Funktionen können fehlerhaft oder instabil arbeiten. Prüfen Sie kritische Vorgänge wie den IMEI-Wechsel unbedingt manuell im Administrationspanel des Routers. Vergewissern Sie sich, dass die IMEI tatsächlich geändert wurde, bevor Sie eine neue SIM-Karte einsetzen.

---

## ⁉️ [Häufig gestellte Fragen](https://docs.cbf.st/de/anon4g-faq/)

---

## 🔑 Zugang erhalten

P&A Patch lässt sich ohne Zugangsschlüssel nicht installieren. Reihenfolge:

1. **Abonnement bezahlen** — lifetime, ein Router.
2. **Werk-MAC-Adresse** des Routers an den Support senden.
3. **Zugangsschlüssel erhalten** — er ist an Ihren Router gebunden.
4. **Patch installieren** nach der Anleitung unten und den Schlüssel eingeben.

**Kaufen / Schlüssel erhalten:** shop@cyberfantomo.org, Telegram [@shop_cyberfantomo](https://t.me/shop_cyberfantomo). Details — im Abschnitt [„Bedingungen, Erwerb und Aktivierung“](#license-terms).

**Schlüssel schon vorhanden?** → [Zur Installation](#-schnellstart).

---

## 🚀 Schnellstart

> [!WARNING]
> **Holen Sie sich zuerst den Zugangsschlüssel.** Die Befehle unten funktionieren ohne gültige Lizenz nicht. Falls Sie noch keinen Schlüssel haben — [Zugang erhalten](#-zugang-erhalten).

Wählen Sie eine der beiden Methoden. **Methode 1** wird empfohlen — sie ist vollautomatisch und erfordert keine manuelle Verbindung zur Router-Konsole.

### Methode 1: Automatischer Start (empfohlen)

#### 💻 Für Windows (7 / 8 / 10 / 11)

Für Windows gibt es ein fertiges Automatisierungspaket. Laden Sie das offizielle Bat-Skript herunter, starten Sie es per Doppelklick und folgen Sie den Hinweisen auf dem Bildschirm.

[![Download One-Click Installer](https://img.shields.io/badge/Download-One--Click%20Installer-green?for-the-badge&logo=windows)](https://github.com/cbfst/pr-pap/raw/main/pap-oneclick-installer.bat)

#### 📱 Für Unix-Systeme und Smartphones

**Android [(Termux)](https://play.google.com/store/apps/details?id=com.termux) / Linux (Terminal) / macOS (Terminal):**

```bash
(curl -fsSL https://raw.githubusercontent.com/cbfst/pr-pap/main/setup.sh 2>/dev/null || curl -fsSL https://codeberg.org/cbfst/pr-pap/raw/branch/main/setup.sh) | tr -d '\r' > "$HOME/.pap" && [ -s "$HOME/.pap" ] && sh "$HOME/.pap"
```

**iOS [(iSH App)](https://apps.apple.com/us/app/ish-shell/id1436902243):**

```bash
(wget -qO- https://raw.githubusercontent.com/cbfst/pr-pap/main/setup.sh 2>/dev/null || wget -qO- https://codeberg.org/cbfst/pr-pap/raw/branch/main/setup.sh) | tr -d '\r' > "$HOME/.pap" && [ -s "$HOME/.pap" ] && sh "$HOME/.pap"
```

---

### Methode 2: Direkte Installation per SSH am Router

Melden Sie sich per SSH am Router an und fügen Sie diesen Befehl ein:

```bash
cd /tmp && for f in decrypt_installer.sh encrypted_installer.txt; do wget -qO $f https://raw.githubusercontent.com/cbfst/pr-pap/main/$f || wget -qO $f https://codeberg.org/cbfst/pr-pap/raw/branch/main/$f; done && chmod +x decrypt_installer.sh && ash decrypt_installer.sh
```

Optionen: `--lang=en|ru|es|de`, `--reinstall`, `--no-reboot`.

Ist P&A Patch bereits installiert, hält der Installer vor jedem Update an. Zum Neuinstallieren `--reinstall` verwenden.

---

⚠️ Achtung: In einigen Ländern ist die Änderung der IMEI illegal und kann mit Bußgeldern oder Strafverfolgung geahndet werden. Dazu gehören beispielsweise Belarus, das Vereinigte Königreich, Kasachstan, Lettland und andere. Prüfen Sie vor der Nutzung das lokale Recht — Sie tragen alle Risiken und die volle Verantwortung.

---

<a id="license-terms"></a>
## 📄 Bedingungen, Erwerb und Aktivierung von P&A Patch

1. Support wird nur Inhabern eines aktiven Abonnements gewährt.
2. Abonnementtyp: lebenslang.
3. Kompatibilität: GL-E750 / GL-E750V2 (Mudi) mit Firmware 4.3.8 — 4.3.26.
4. Knackversuche, Entschlüsselung oder Weitergabe des entschlüsselten Installers verletzen das Urheberrecht.
5. Änderungen an installierten Komponenten sind auf eigenes Risiko erlaubt und beenden den Anspruch auf technischen Support.
6. Aktivierung
   - Um den Zugangsschlüssel zu erhalten, zahlen Sie das Abonnement über den technischen Support und senden die Werk-MAC-Adresse Ihres Routers.
   - Die MAC-Adresse wird benötigt, um den Router in der Datenbank für lebenslange Abonnements zu registrieren.
   - Die MAC-Adresse wird in einen nicht umkehrbaren kryptografischen Fingerabdruck (HMAC-SHA256 mit privatem Schlüssel) umgewandelt. In der Datenbank liegt nur der Fingerabdruck, die Adresse selbst gelangt nicht hinein.
   - Nach der Installation von Privacy & Anonymity Patch ändert sich die MAC-Adresse des Geräts.
   - Wir überwachen Ihr Gerät nach der Installation NICHT.

7. Privatsphäre
   - Zur Update-Prüfung wird nur ein anonymisierter Lizenz-Fingerabdruck aus der Werk-MAC des Routers benötigt. Die MAC selbst wird nicht gesendet.
   - Die MAC wird einmal lokal gelesen, in einen nicht umkehrbaren Fingerabdruck umgewandelt und mit der Datenbank abgeglichen.
   - Aus dem Fingerabdruck lässt sich die MAC nicht wiederherstellen, und derselbe Router liefert immer denselben Fingerabdruck, so bleibt die Lizenz dauerhaft an das Gerät gebunden.

#### 🛒 Fragen zu Abonnement und Support richten Sie hierhin:

- E-mail:   shop@cyberfantomo.org
- Telegram: [@shop_cyberfantomo](https://t.me/shop_cyberfantomo)
- Jabber:   shop_cyberfantomo@jabb.im (OMEMO)
- Matrix:   shop_cyberfantomo@matrix.org
- Simplex:  https://smp18.simplex.im/a#wXfNXcP319FOFs0iz1ulw52oQ3uVxXPEiO2PrUY-YM0
- Session:  051d4ee58c4131ca66f81e51b7e3d763e1cbca916506d53fd9470599b92d561777
- TOX:      76AFEEA3D27E7313E9E8F1B20EB07331B7988A5A6FFFDAC55573E5B938A2C91635C99EE33E16

---

## 🚨 Ich verstehe gar nichts, ich habe einen GL-E750 und WILL P&A Patch. Was muss ich tun?

Wenn Sie nicht verstehen, wie man ein Abonnement für P&A Patch bekommt, folgen Sie diesen einfachen Schritten:

1. Was ist ein Abonnement?
   - Ein Abonnement verschafft einen Zugangsschlüssel und trägt Ihren Router in unsere Datenbank vertrauenswürdiger Geräte ein. (Nötig für Installation oder Neuinstallation.)
   - Der Zugangsschlüssel entschlüsselt das Skript und installiert P&A Patch auf Ihrem Router. (Das Abonnement gilt nur für einen Router — für den zweiten ist ein neues nötig.)

2. Was soll ich tun?
   - Den technischen Support kontaktieren und das Abonnement bezahlen.
   - Dem Support die Werk-MAC-Adresse Ihres Routers senden.
   - Daraus wird ein nicht umkehrbarer Fingerabdruck berechnet, über den der Router in die Datenbank kommt. Die Adresse selbst wird nicht gespeichert.

3. Wo finde ich die MAC-Adresse des Routers?
   - Hier ist die [Anleitung](https://cyberfantomo.org/anon4g_getmac_en).

4. Was passiert danach?
   - Nach Zahlung und Prüfung der MAC-Adresse senden wir Ihnen einen Zugangsschlüssel zum Entschlüsseln des Skripts.
   - Es ist derselbe Zugangsschlüssel für die Installation und den vollen Funktionsumfang von P&A Patch.

5. Wenn ich den Router auf Werkseinstellungen zurücksetze, wird der Zugangsschlüssel erneut verlangt?
   - Nein, Ihr Router bleibt dauerhaft in der Liste vertrauenswürdiger Geräte und Sie können P&A Patch ohne erneute Eingabe des Zugangsschlüssels installieren.

## Wenn Sie immer noch nichts verstehen, brauchen Sie es nicht — schließen Sie diese Seite. 😎

---

## 📜 Lizenz

Die Installer-Skripte und Launcher stehen unter der Open-Box-Lizenz 1.0 (`Open-Box-1.0`). Das Binärpaket steht unter seiner eigenen BSD-3-Clause-Lizenz; alle Urheberrechtshinweise des Originalprojekts bleiben erhalten.

Der vollständige Lizenztext liegt in der Datei [LICENSE](LICENSE), kanonische Fassung unter https://cbf.st/obl-1.0. Lizenztexte Dritter liegen im Verzeichnis [LICENSES](LICENSES), die Komponentenliste in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## ⚠️ Haftungsausschluss

Die Software wird „wie besehen“ bereitgestellt. Die Autoren haften nicht für Geräteausfälle durch Flash-Verschleiß, unzureichende Stromversorgung oder fehlerhafte fremde Änderungen am Netzwerk-Stack.

GL.iNet ist eine Marke von GL Technologies (Hong Kong) Limited. P&A Patch ist eine unabhängige Modifikation von CyberFantomo / CBF.ST, nicht mit GL.iNet verbunden, weder unterstützt noch gesponsert.

## 🎓 Autorschaft

Das Projekt wird von [CyberFantomo Security Technologies](https://cbf.st) entwickelt und gepflegt.

## 📬 Kontakt zum Team

* **E-mail:** shop@cyberfantomo.org
* **Telegram:** [@shop_cyberfantomo](https://t.me/shop_cyberfantomo)
* **Jabber:** shop_cyberfantomo@jabb.im (OMEMO)
* **Matrix:** shop_cyberfantomo@matrix.org
* **Simplex:** https://smp18.simplex.im/a#wXfNXcP319FOFs0iz1ulw52oQ3uVxXPEiO2PrUY-YM0
* **Session:** 051d4ee58c4131ca66f81e51b7e3d763e1cbca916506d53fd9470599b92d561777
* **TOX:** 76AFEEA3D27E7313E9E8F1B20EB07331B7988A5A6FFFDAC55573E5B938A2C91635C99EE33E16

---

## ☕ Projekt unterstützen

Wenn unsere Arbeit Ihnen Zeit gespart oder geholfen hat, können Sie das Team unterstützen:

* **BTC:** `37tNE18Qinzkyg6LQTMDoTGysgQ2QajsJp`
* **XMR:** `89aWEzwwfLJU6SnsNn9MUhQiztdUSPKYjC5TJKrWEAE12RmnNnaegh8jQrmnsynGpXBEqEZAQjGEFPkpF4eJ9xh7LjhnQr3`
* **USDT TRC-20:** `TVRfnu7rXCCXe1SyJbeRTCC19a1aptsTEx`
* **TRX:** `TPedCSDS3iKL1PvLqMztGW6axyHQjzNWJR`
* **LTC:** `LQjhe4FWJ3SpHjaLPLz4sq8ppe7ghJbWjT`
* **GRAM (ex-TON):** `UQBtB-0ltjdw11y8S2oXKXGqIBDSbXIc8LbxO7LKHn_goJUn`

---

## 🔄 Verwandte Repositories

- [IronUpdate](https://codeberg.org/cbfst/pr-ironupdate) — unstoppable One-Click-Lösung zur Wiederherstellung von opkg und Repositories auf GL.iNet-Routern (OpenWrt). Repariert automatisch defekte oder blockierte Paket-Feeds, findet funktionierende Mirrors und ermöglicht eine reibungslose Paketinstallation, selbst wenn der Werks-Manager versagt.
- [AutoExtroot](https://codeberg.org/cbfst/pr-tools/#autoextroot) — unaufhaltsamer extroot-Installer für OpenWrt-Router. Erweitert den Systemspeicher über USB oder microSD.
- [PassWall v1 installer](https://codeberg.org/cbfst/pr-passwall) — geprüfter PassWall-Stack für leistungsschwache Router.
 
