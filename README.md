# MiPrimeraAppSwift (SwiftUI para iPhone 12 desde Windows)

App nativa escrita 100% en **Swift + SwiftUI**, lista para compilar gratis en la nube con **GitHub Actions (`macos-latest`)** e instalar en tu **iPhone 12** sin Mac y sin cuenta paga de Apple Developer.

## Qué incluye
- **Inicio:** Banner SwiftUI, contador interactivo con vibración **Taptic Engine** (`UIImpactFeedbackGenerator`) e información real del dispositivo (modelo, versión de iOS y batería).
- **Tareas:** Lista de tareas persistente guardada directo en tu iPhone (`@AppStorage`), con checkmarks táctiles y borrar deslizando.
- **Ajustes:** Selector de tema (Sistema / Claro / Oscuro) y color de acento en tiempo real.

## Pasos para compilar e instalar gratis en tu iPhone 12

### 1. Subir a GitHub (compila el `.ipa` gratis)
1. Crea un repositorio nuevo en https://github.com/new (público o privado; en público los minutos de macOS son ilimitados).
2. En PowerShell dentro de esta carpeta:
   ```powershell
   git remote add origin https://github.com/TU_USUARIO/MiPrimeraAppSwift.git
   git branch -M main
   git push -u origin main
   ```
3. Entra a tu repo en GitHub → pestaña **Actions** → espera ~2-3 minutos a que termine **Build iOS IPA (Unsigned)** en verde.
4. Haz clic en el workflow completado → sección **Artifacts** → descarga **`MiPrimeraAppSwift-IPA`** y descomprime el `.zip` para obtener **`MiPrimeraAppSwift.ipa`**.

### 2. Instalar en tu iPhone 12 desde Windows (Gratis)
1. Instala **iTunes** (versión directa de Apple, no Microsoft Store) e **iCloud** en Windows si no los tienes (necesarios para los drivers USB del iPhone).
2. Descarga e instala **Sideloadly** (https://sideloadly.io) en Windows.
3. Conecta tu **iPhone 12** por cable USB al PC y toca **Confiar** en la pantalla del iPhone.
4. Abre **Sideloadly**:
   - Arrastra `MiPrimeraAppSwift.ipa` al recuadro de IPA.
   - Selecciona tu iPhone 12 en *iDevice*.
   - Escribe tu **Apple ID** gratuito y pulsa **Start** (te pedirá contraseña / código 2FA para firmar el `.ipa` a tu nombre).
5. En tu iPhone 12:
   - **Confiar en tu perfil:** *Ajustes → General → VPN y gestión de dispositivos* → toca tu Apple ID → **Confiar**.
   - **Activar Modo Desarrollador** (solo la primera vez): *Ajustes → Privacidad y seguridad → Modo Desarrollador* → Activar (reinicia el iPhone y confirma).
6. ¡Abre **Mi App Swift** desde tu pantalla de inicio!

> **Nota de Apple:** Con Apple ID gratuito, las apps instaladas por Sideloadly duran **7 días** y luego solo vuelves a darle *Start* en Sideloadly (o activas la opción de refresco automático por Wi-Fi que trae Sideloadly).
