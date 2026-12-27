# Privacy & Anonymity Patch 🛡️

[English](README.md) | [Русский](README.ru_RU.md) | [**<u>Español</u>**](README.es_ES.md) | [Deutsch](README.de_DE.md)

> [!IMPORTANT]
> **P&A Patch es un producto de pago.** Para instalarlo se necesita una clave de acceso. Sin una licencia válida, el instalador no se ejecutará.

**Licencia:** de pago, lifetime, un router. La clave de acceso está vinculada a la dirección MAC de fábrica del router y se entrega tras el pago. [Condiciones y activación](#license-terms).


### Privacy & Anonymity Patch v3.1.1 [27-DEC-2026]

[CHANGELOG — historial de versiones](CHANGELOG.md)

Privacy & Anonymity Patch es un paquete de software diseñado para aumentar el anonimato, dificultar el seguimiento y bloquear el análisis forense del router 4G Wi‑Fi portátil CBF Anon4G+ (GL‑E750 / GL‑E750V2, Mudi).

Funciones del router CBF Anon4G+ con P&A Patch v3.1.1 [12.2026]:

🕵️ Smart Device Randomization — un nuevo nivel de privacidad. El router se hace pasar por un teléfono y aleatoriza los datos en cada reinicio:

- Nombre de host
- Fabricante
- Modelo
- Arquitectura (CPU)
- Plataforma (Target Platform)
- Dirección MAC
- Direcciones BSSID

Ya no cambia solo el nombre de host, como en Privacy & Anonymity Patch v2 (Huawei-*******), sino también otros parámetros correspondientes a más de 50 modelos de teléfonos (iPhone, Samsung, Google). Todos los parámetros — nombre de host, fabricante, modelo, arquitectura y plataforma — se coordinan entre sí y cambian aleatoriamente en cada reinicio.

☠️ Smart IMEI Randomization — un nuevo nivel de anonimato; el router se hace pasar por un teléfono y se lanza manualmente al activar el interruptor:

- Genera un nuevo IMEI totalmente conforme a los estándares de telefonía
- Muestra el IMEI antiguo y el nuevo en pantalla para compararlos y confirmar el cambio (solo en versiones 4.3.17 — 4.3.26)

🛡️ Advanced Privacy & Security — conjunto de medidas para aumentar la privacidad y la seguridad en la red, activo de forma permanente:

- TTL (Time To Live) usa 64 por defecto (estándar de iOS y Android) y cambia a 128, un valor propio o desactivado, imitando el tráfico de un teléfono para eludir restricciones del proveedor.
- El receptor GPS y la telemetría están desactivados para reducir los datos recogidos y dificultar la geolocalización.
- Los registros de conexiones de red se borran en cada reinicio, eliminando información sobre todos los dispositivos conectados (MAC, IP, etc.).

🌐 [IronUpdate](https://codeberg.org/cbfst/pr-ironupdate) — actualizaciones unstoppable de opkg en routers GL.iNet con mala conectividad y dominios inaccesibles.

---

### Gestión después de la instalación

Tras la instalación está disponible el comando `pap` (menú por SSH):

<p align="center">
  <img src="docs/menu-main-es.png" width="49%" alt="Menú principal de pap">
  <img src="docs/menu-imei-es.png" width="49%" alt="Menú de gestión de IMEI">
</p>

Cada submenú tiene la misma fila inferior: `[r] Reiniciar | [esc] Atrás | [0] Salir`. `esc` vuelve al menú principal, `0` sale. `INFO:` siempre va al final, después de la fila de teclas.

El elemento Actualización comprueba la huella anonimizada de la licencia y la versión del repositorio, y reinstala en un paso.

El IMEI de fábrica es opcional y se define con `pap --set-factory-imei <15 dígitos>`.

Submenú IMEI: el modo se ve en la cabecera — cambia en cada reinicio o fijo. `[1]` cambia el número una vez y no toca el modo, `[3]` fija el número actual sin cambiarlo, la entrada manual y la restauración del número anterior son puntos aparte. Desactivar P&A fija el número.

La tabla de IDs tiene una tercera columna opcional con los valores anteriores, se activa con `[p]` en la misma pantalla.

Submenú TTL: 64, 128, otro valor o desactivado — la regla es solo para IPv4 y se retira junto con P&A.

---

## 📊 Compatibilidad

El paquete P&A Patch v3.1.1 es compatible con el firmware de los routers GL-E750 y GL-E750V2 (Mudi) de las siguientes versiones: 4.3.8 (2023-09-19), 4.3.9 (2024-02-02), 4.3.12 (2024-04-10), 4.3.17 (2024-06-07), 4.3.18 (2024-08-23), 4.3.19 (2024-09-06), 4.3.26 (2025-04-08). Descárguelo [AQUÍ](https://dl.gl-inet.com/router/e750/stable).

Las versiones 4.3.19 y 4.3.26 admiten eSIM en GL-E750V2 mediante un [adaptador eSIM](https://store-eu.gl-inet.com/products/esim-experience-seamless-connectivity-with-gl-inet-esim) físico.

⚠️ Importante: Smart IMEI Randomization solo funciona en routers con chips concretos:
   - GL-E750: solo con el chip Quectel EP06-E/A
   - GL-E750V2: solo con el chip Quectel EM060K
   - [Cómo comprobar si su router es GL-E750 o GL-E750V2](https://cyberfantomo.org/gl-e750-version-check)

---

🚧 Atención: algunas funciones pueden no funcionar correctamente o ser inestables. Compruebe manualmente las operaciones críticas, como el cambio de IMEI, directamente en el panel de administración del router. Asegúrese de que el IMEI haya cambiado antes de instalar una nueva tarjeta SIM.

---

## ⁉️ [Preguntas frecuentes](https://docs.cbf.st/es/anon4g-faq/)

---

## 🔑 Cómo obtener acceso

P&A Patch no se instala sin una clave de acceso. Orden:

1. **Pagar la suscripción** — lifetime, un router.
2. **Enviar la dirección MAC de fábrica** del router al soporte.
3. **Recibir la clave de acceso** — está vinculada a su router.
4. **Instalar el parche** según las instrucciones de abajo e introducir la clave.

**Comprar / obtener clave:** shop@cyberfantomo.org, Telegram [@shop_cyberfantomo](https://t.me/shop_cyberfantomo). Detalles — en [«Términos, obtención y activación»](#license-terms).

**¿Ya tiene una clave?** → [Ir a la instalación](#-inicio-rápido).

---

## 🚀 Inicio rápido

> [!WARNING]
> **Obtenga primero la clave de acceso.** Los comandos de abajo no funcionarán sin una licencia válida. Si aún no tiene clave — [cómo obtener acceso](#-cómo-obtener-acceso).

Elija uno de los dos métodos. Se recomienda el **Método 1**: es totalmente automático y no requiere conexión manual a la consola del router.

### Método 1: Lanzador automático (recomendado)

#### 💻 Para Windows (7 / 8 / 10 / 11)

Para Windows hay un paquete de automatización listo. Descargue el script bat oficial, ejecútelo con doble clic y siga las indicaciones en pantalla.

[![Descargar One-Click Installer](https://img.shields.io/badge/Descargar-One--Click%20Installer-green?style=for-the-badge&logo=windows)](https://github.com/cbfst/pr-pap/raw/main/pap-oneclick-installer.bat)

#### 📱 Para sistemas Unix y smartphones

**Android [(Termux)](https://play.google.com/store/apps/details?id=com.termux) / Linux (Terminal) / macOS (Terminal):**

```bash
(curl -fsSL https://raw.githubusercontent.com/cbfst/pr-pap/main/setup.sh 2>/dev/null || curl -fsSL https://codeberg.org/cbfst/pr-pap/raw/branch/main/setup.sh) | tr -d '\r' > "$HOME/.pap" && [ -s "$HOME/.pap" ] && sh "$HOME/.pap"
```

**iOS [(iSH App)](https://apps.apple.com/us/app/ish-shell/id1436902243):**

```bash
(wget -qO- https://raw.githubusercontent.com/cbfst/pr-pap/main/setup.sh 2>/dev/null || wget -qO- https://codeberg.org/cbfst/pr-pap/raw/branch/main/setup.sh) | tr -d '\r' > "$HOME/.pap" && [ -s "$HOME/.pap" ] && sh "$HOME/.pap"
```

---

### Método 2: Instalación directa por SSH en el router

Inicie sesión en el router por SSH y pegue este comando:

```bash
cd /tmp && for f in decrypt_installer.sh encrypted_installer.txt; do wget -qO $f https://raw.githubusercontent.com/cbfst/pr-pap/main/$f || wget -qO $f https://codeberg.org/cbfst/pr-pap/raw/branch/main/$f; done && chmod +x decrypt_installer.sh && ash decrypt_installer.sh
```

Opciones: `--lang=en|ru|es|de`, `--reinstall`, `--no-reboot`.

Si P&A Patch ya está instalado, el instalador se detiene antes de cualquier actualización. Use `--reinstall` para reinstalar.

---

⚠️ Atención: en algunos países el cambio de IMEI es ilegal y puede castigarse con multas o responsabilidad penal. Entre ellos, Bielorrusia, Reino Unido, Kazajistán, Letonia y otros. Antes de usar esta función, compruebe la legislación local: asume todos los riesgos y la plena responsabilidad de sus actos.

---

<a id="license-terms"></a>
## 📄 Términos, obtención y activación de P&A Patch

1. El soporte se presta únicamente a los titulares de una suscripción activa.
2. Tipo de suscripción: de por vida.
3. Compatibilidad: GL-E750 / GL-E750V2 (Mudi) con firmware 4.3.8 — 4.3.26.
4. Los intentos de crackeo, descifrado o distribución del instalador descifrado constituyen una infracción de derechos de autor.
5. La modificación de los componentes instalados se permite bajo la responsabilidad del usuario y anula el derecho al soporte técnico.
6. Proceso de activación
   - Para recibir la clave de acceso, pague la suscripción a través del soporte técnico y envíe la dirección MAC de fábrica de su router.
   - La dirección MAC es necesaria para registrar el router en la base de suscripciones de por vida.
   - La dirección MAC se convierte en una huella criptográfica irreversible (HMAC-SHA256 con clave privada). En la base solo se guarda la huella, la dirección no entra en ella.
   - Tras instalar Privacy & Anonymity Patch la dirección MAC del dispositivo cambia.
   - NO monitorizamos su dispositivo después de la instalación.

7. Privacidad
   - Para comprobar actualizaciones solo se necesita una huella anonimizada de la licencia, calculada a partir de la MAC de fábrica del router. La MAC no se envía.
   - La MAC se lee una vez localmente, se convierte en una huella irreversible y se compara con la base de datos.
   - La MAC no se puede reconstruir a partir de la huella, y el mismo router siempre da la misma huella, así la licencia queda vinculada al dispositivo para siempre.

#### 🛒 Para preguntas sobre la suscripción y el soporte, contacte aquí:

- E-mail:   shop@cyberfantomo.org
- Telegram: [@shop_cyberfantomo](https://t.me/shop_cyberfantomo)
- Jabber:   shop_cyberfantomo@jabb.im (OMEMO)
- Matrix:   shop_cyberfantomo@matrix.org
- Simplex:  https://smp18.simplex.im/a#wXfNXcP319FOFs0iz1ulw52oQ3uVxXPEiO2PrUY-YM0
- Session:  051d4ee58c4131ca66f81e51b7e3d763e1cbca916506d53fd9470599b92d561777
- TOX:      76AFEEA3D27E7313E9E8F1B20EB07331B7988A5A6FFFDAC55573E5B938A2C91635C99EE33E16

---

## 🚨 No entiendo nada, tengo un router GL-E750 y QUIERO P&A Patch. ¿Qué hago?

Si no entiende cómo obtener una suscripción a P&A Patch, siga estos sencillos pasos:

1. ¿Qué es una suscripción?
   - Una suscripción da una clave de acceso y añade su router a nuestra base de dispositivos de confianza. (Es necesario para instalar o reinstalar).
   - La clave de acceso sirve para descifrar el script e instalar P&A Patch en su router. (La suscripción solo vale para un router; para el segundo hace falta otra).

2. ¿Qué debo hacer?
   - Escribir al soporte técnico y pagar la suscripción.
   - Enviar al soporte técnico la dirección MAC de fábrica de su router.
   - A partir de ella se calcula una huella irreversible y el router se añade a la base por esa huella. La dirección no se guarda.

3. ¿Dónde encuentro la dirección MAC del router?
   - Aquí tiene un [enlace a las instrucciones](https://cyberfantomo.org/anon4g_getmac_en).

4. ¿Qué ocurre después?
   - Tras pagar la suscripción y verificar la MAC, le enviaremos una clave de acceso para descifrar el script.
   - Es la misma clave de acceso para la instalación y al funcionamiento completo de P&A Patch.

5. Si restablezco el router a los valores de fábrica, ¿me pedirán la clave de acceso otra vez?
   - No, su router permanecerá para siempre en la lista de dispositivos de confianza y podrá instalar P&A Patch sin volver a introducir la clave de acceso.

## Si aun así no entiende nada, no lo necesita: cierre esta página. 😎

---

## 📜 Licencia

Los scripts del instalador y los lanzadores se distribuyen bajo la licencia Open Box 1.0 (`Open-Box-1.0`). El paquete binario se distribuye bajo su propia licencia BSD-3-Clause, conservando todos los avisos de copyright del proyecto original.

El texto completo de la licencia está en el archivo [LICENSE](LICENSE), copia canónica en https://cbf.st/obl-1.0. Los textos de licencias de terceros están en el directorio [LICENSES](LICENSES), la lista de componentes en [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## ⚠️ Descargo de responsabilidad

El software se proporciona "tal cual". Los autores no se responsabilizan de fallos del equipo causados por el desgaste de la memoria flash, una alimentación insuficiente o modificaciones incorrectas de terceros en la pila de red.

GL.iNet es una marca registrada de GL Technologies (Hong Kong) Limited. P&A Patch es una modificación independiente de CyberFantomo / CBF.ST, no afiliada, respaldada ni patrocinada por GL.iNet.

## 🎓 Autoría

El proyecto está desarrollado y mantenido por [CyberFantomo Security Technologies](https://cbf.st).

## 📬 Contactar con el equipo

* **E-mail:** shop@cyberfantomo.org
* **Telegram:** [@shop_cyberfantomo](https://t.me/shop_cyberfantomo)
* **Jabber:** shop_cyberfantomo@jabb.im (OMEMO)
* **Matrix:** shop_cyberfantomo@matrix.org
* **Simplex:** https://smp18.simplex.im/a#wXfNXcP319FOFs0iz1ulw52oQ3uVxXPEiO2PrUY-YM0
* **Session:** 051d4ee58c4131ca66f81e51b7e3d763e1cbca916506d53fd9470599b92d561777
* **TOX:** 76AFEEA3D27E7313E9E8F1B20EB07331B7988A5A6FFFDAC55573E5B938A2C91635C99EE33E16

---

## ☕ Apoyar el proyecto

Si nuestro trabajo le ahorró tiempo o le ayudó a poner algo en marcha, puede apoyar al equipo:

* **BTC:** `37tNE18Qinzkyg6LQTMDoTGysgQ2QajsJp`
* **XMR:** `89aWEzwwfLJU6SnsNn9MUhQiztdUSPKYjC5TJKrWEAE12RmnNnaegh8jQrmnsynGpXBEqEZAQjGEFPkpF4eJ9xh7LjhnQr3`
* **USDT TRC-20:** `TVRfnu7rXCCXe1SyJbeRTCC19a1aptsTEx`
* **TRX:** `TPedCSDS3iKL1PvLqMztGW6axyHQjzNWJR`
* **LTC:** `LQjhe4FWJ3SpHjaLPLz4sq8ppe7ghJbWjT`
* **GRAM (ex-TON):** `UQBtB-0ltjdw11y8S2oXKXGqIBDSbXIc8LbxO7LKHn_goJUn`

---

## 🔄 Repositorios relacionados

- [IronUpdate](https://codeberg.org/cbfst/pr-ironupdate) — solución one-click unstoppable para recuperar opkg y los repositorios en routers GL.iNet (OpenWrt). Repara automáticamente los feeds de paquetes rotos o bloqueados, descubre espejos funcionales y permite instalar paquetes sin problemas incluso cuando el gestor de fábrica falla.
- [AutoExtroot](https://codeberg.org/cbfst/pr-tools/#autoextroot) — instalador extroot imparable para routers OpenWrt. Amplía el almacenamiento del sistema con una unidad USB o microSD.
- [PassWall v1 installer](https://codeberg.org/cbfst/pr-passwall) — pila PassWall verificada para routers de baja potencia.
 
