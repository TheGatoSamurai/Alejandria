
# Alejandría

Este proyecto es mi proyecto de título y estará en modo privado, solo para mi uso personal. La idea principal es desarrollar una aplicación basada en Flutter que pueda ser desplegada como una app en el futuro.

## Estado actual
- Proyecto en etapa inicial, base de Flutter creada.
- Estructura preparada para desarrollo multiplataforma (Android, iOS, Web, Desktop).

## Objetivos
- Desarrollar una aplicación robusta y escalable.
- Aprender y aplicar buenas prácticas de Flutter y desarrollo móvil.
- Preparar el proyecto para un posible despliegue en tiendas de aplicaciones.

## Notas
- El repositorio permanecerá privado durante el desarrollo.
- Documentación y avances se mantendrán actualizados en este README.

---

---

## Instrucciones para desarrollo

### Requisitos previos
- Tener instalado [Flutter](https://docs.flutter.dev/get-started/install) (última versión estable recomendada)
- Tener instalado [Android Studio](https://developer.android.com/studio)
- Tener configurado el emulador de Android o un dispositivo físico
- Git (opcional, para clonar el repositorio)

### Configuración de Flutter
1. Descarga Flutter desde la [página oficial](https://docs.flutter.dev/get-started/install).
2. Descomprime el archivo en una ruta de tu preferencia, por ejemplo: `C:\src\flutter`.
3. Agrega Flutter al PATH del sistema:
	- Abre el Panel de Control > Sistema > Configuración avanzada del sistema > Variables de entorno.
	- En "Variables del sistema", busca la variable `Path` y haz clic en "Editar".
	- Agrega la ruta donde descomprimiste Flutter, por ejemplo: `C:\src\flutter\bin`.
	- Acepta y cierra todas las ventanas.
4. Verifica la instalación abriendo una terminal y ejecutando:
	```
	flutter doctor
	```
	Sigue las instrucciones para instalar cualquier dependencia faltante (Android SDK, licencias, etc).

### Abrir el proyecto en Android Studio
1. Abre Android Studio.
2. Selecciona "Open an existing project" y elige la carpeta raíz de este repositorio.
3. Espera a que Android Studio indexe el proyecto y descargue las dependencias.
4. Si es la primera vez, ejecuta en la terminal:
	```
	flutter pub get
	```

### Ejecutar la aplicación
1. Conecta un emulador o dispositivo físico.
2. Haz clic en el botón de "Run" (▶️) en Android Studio o ejecuta en la terminal:
	```
	flutter run
	```

### Otras plataformas
Para ejecutar en web, usa:
```
flutter run -d chrome
```
Para escritorio (Windows, Linux, macOS), asegúrate de tener los requisitos y ejecuta:
```
flutter run -d windows
```
o el sistema correspondiente.

---

**Desarrollado por:** Gerald Quiñenao
**Fecha de inicio:** Diciembre 2025
