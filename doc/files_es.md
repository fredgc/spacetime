---
title: Gestión de Archivos
---

El panel lateral izquierdo (accesible mediante el icono de Menú) ofrece
opciones de archivo y portapapeles:

## 1. Opciones de Archivo

-   **Nuevo**: Borra la escena actual para comenzar a dibujar en un lienzo en
    blanco.

-   **Abrir**: Le permite cargar un dibujo desde:

    -   **Recientes**: Vuelva a abrir dibujos usados recientemente, suba un
        archivo local (**Subir desde archivo**) o pegue desde el portapapeles
        (**Cargar desde el portapapeles**).

    -   **Datos Locales**: Elija archivos guardados en el almacenamiento local
        del dispositivo.

    -   **Google Drive**: Acceda a dibujos sincronizados desde sus archivos de
        Google Drive.

-   **Guardar**: Guarda el dibujo actual en el almacenamiento local, el
    portapapeles o Google Drive.

-   **Guardar como**: Guarda el dibujo actual en una nueva ubicación (Datos
    Locales, Google Drive o descarga de archivo local).

## 2. Integración con el Portapapeles

-   **Copiar al Portapapeles**: Copia la escena serializada como una cadena
    JSON sin procesar o como una URL compartible con los datos JSON
    codificados.

-   **Pegar desde el Portapapeles**: Analiza una cadena JSON copiada o una URL
    compartible desde el portapapeles y carga el dibujo.

## 3. Compartir Diagramas y Enlaces para el Aula {#sharing-links}

Profesores y estudiantes pueden compartir diagramas directamente en programas
de estudio, plataformas educativas (LMS) o correos electrónicos sin que los
destinatarios deban instalar nada:

-   **URLs compartibles autónomas (Recomendado para el aula)**: Tras crear un
    diagrama, elija **Menú -> Archivo -> Guardar -> Copiar URL** (o **Guardar
    como -> Copiar URL**). Esto copia un enlace directo con el formato
    `https://spacetime.gchouse.org/#/scene?json=...` con todo el diagrama
    incluido en la URL. Quien haga clic abrirá el diagrama de inmediato sin
    iniciar sesión ni necesitar permisos de Google Drive.

-   **Compartir mediante Google Drive**: Guarde un dibujo `.spacetime` en
    Google Drive y compártalo con los estudiantes (por ejemplo, *Cualquier
    persona con el enlace puede ver*). Los estudiantes deben abrir el archivo
    en [Google Drive](https://drive.google.com) y elegir **Abrir con ->
    Spacetime Drawing Tool** para otorgar permiso de lectura a la aplicación.

-   **Tutoriales integrados**: Para lecciones guiadas a ritmo propio
    (simultaneidad, dilatación del tiempo, contracción de la longitud y la
    paradoja de los gemelos), indique a los estudiantes **Menú ->
    Tutoriales**.

## 4. Subir / Descargar

-   **Subir**: Importe un archivo JSON desde su computadora mediante **Archivo
    -> Abrir -> Recientes -> Subir desde archivo**.

-   **Descargar**: Exporte la escena activa como archivo JSON descargable
    mediante **Archivo -> Guardar como -> Recientes**.

## 5. Configuración de Google Drive y Archivos Antiguos {#google-drive-setup}

Para proteger su privacidad, la Versión 6 utiliza el permiso limitado por
archivo de Google Drive (`drive.file`). Spacetime solo puede acceder a los
archivos creados por esta versión o abiertos explícitamente desde Google
Drive.

### Conexión dentro de Spacetime

-   Abra el **Menú** (icono superior izquierdo), expanda **Archivo** y elija
    **Abrir** o **Guardar como**.

-   Cambie a la pestaña **Google Drive**.

-   Inicie sesión con su cuenta de Google y apruebe el acceso. Deje marcadas
    ambas casillas de permiso para que Spacetime pueda acceder a sus dibujos y
    registrar **Abrir con** en Google Drive.

### Instalación en Google Drive (Web)

-   Abra [Google Drive](https://drive.google.com) en su navegador.

-   Haga clic en el icono de **Configuración**, elija **Configuración** y
    seleccione **Administrar aplicaciones**.

-   Confirme que **Spacetime Drawing Tool** esté en la lista o haga clic en
    **Conectar más aplicaciones** e instálela desde Google Workspace
    Marketplace.

### Solución de Problemas de Autorización (Usuarios anteriores a 6.4) {#troubleshooting}

Si tiene problemas al autorizar Google Drive tras usar una versión anterior a
la 6.4, desconecte la aplicación en **Google Drive -> Configuración ->
Administrar aplicaciones**, vuelva a instalar **Spacetime Drawing Tool** e
inicie sesión de nuevo. Si aparecen dos aplicaciones, utilice la del icono con
fondo morado y texto verde.

### Cargar Archivos Antiguos (Versión 6.3 y anteriores)

Los archivos guardados en la versión 6.3 o anteriores no aparecerán en
**Archivo -> Abrir -> Google Drive** hasta otorgar acceso a la versión 6.4:

-   **Abrir con desde Google Drive**: Haga clic derecho sobre el archivo en
    [Google Drive](https://drive.google.com) y elija **Abrir con -> Spacetime
    Drawing Tool** (icono de fondo morado).

-   **Subir archivo local**: Descargue el archivo y cárguelo mediante **Menú
    -> Archivo -> Abrir -> Recientes -> Subir desde archivo**.

-   **Pegar desde el portapapeles**: Copie el JSON del dibujo (por ejemplo,
    desde la [Versión 5](https://spacetime.gchouse.org/version5/index.html)) y
    elija **Menú -> Archivo -> Abrir -> Cargar desde el portapapeles**.

### Cargar Archivos Antiguos (Versión 5 y anteriores) {#version-5-files}

La Versión 6 es compatible con los dibujos guardados en la Versión 5 y
anteriores y los convierte automáticamente al cargarlos. Si los objetos se ven
demasiado pequeños o mal centrados, abra el menú derecho, elija **Vista** y
haga clic en **Ajustar escena**.
