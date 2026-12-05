# Pulso de Fe — App Android (Capacitor)

La app es un contenedor nativo que abre https://pulsodefe.org dentro de un WebView.
Todo el sitio (Biblia, devocionales, oración, panel /multimedia, API, admin) sigue
viviendo en tu servidor: cuando publiques cambios en el sitio, la app los muestra sin
actualizar el APK. Si no hay internet, muestra una pantalla "Sin conexión" con reintento.

## Compilar (en tu PC)

Requisitos: Node 18+, JDK 17+, Android Studio (SDK instalado).

    npm install
    npm run setup        # crea /android, genera iconos y sincroniza
    npm run open         # abre Android Studio -> Run en tu teléfono
    # o por consola:
    npm run apk          # android/app/build/outputs/apk/debug/app-debug.apk

O todo de una vez: `bash scripts/build-android.sh`

## Publicar en Google Play

1. Cambia `appId` en capacitor.config.json si quieres otro (ahora org.pulsodefe.app).
2. Crea un keystore y configura firma en android/app/build.gradle.
3. `npm run aab` -> android/app/build/outputs/bundle/release/app-release.aab
4. Sube el .aab a Play Console.
Nota: Google puede rechazar apps que sean solo un sitio envuelto. Conviene sumar algo
nativo (notificaciones push del versículo diario, por ejemplo).

## iOS
Agrega `@capacitor/ios`, ejecuta `npx cap add ios` y compila en un Mac con Xcode.

## Panel de transmisión en el teléfono
/multimedia sincroniza pantallas con BroadcastChannel, que solo funciona entre pestañas
del mismo navegador/dispositivo. Desde un teléfono no puede mandar a otro proyector u
OBS. Para eso hay que cambiar la sincronización a WebSocket/SSE en server.js.
