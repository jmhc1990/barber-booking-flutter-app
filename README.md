# TuBarbería, gestión de reservas para barberías

Aplicación móvil multiplataforma desarrollada en **Flutter** y **Firebase**
para gestionar citas, servicios, personal y vacaciones en una barbería.
Proyecto de prácticas del ciclo DAM, con autenticación, roles y reglas de
seguridad de Firestore por rol.

## Características

- **Autenticación de usuarios** con Firebase Auth y registro de clientes.
- **Roles** de administrador, personal (staff) y cliente, con navegación
  distinta según el rol leído de Firestore.
- **Reservas en tiempo real** con Cloud Firestore: crear cita, ver mis
  citas, historial, detalle y cancelación.
- **Catálogo de servicios** gestionado por el administrador, con precio y
  duración.
- **Gestión de personal**: alta de barberos, especialización, perfil y días
  libres o vacaciones.
- **Reglas de seguridad de Firestore** por rol en `firestore.rules`: el
  cliente solo cancela su cita, el personal solo cambia el estado de las
  suyas, el catálogo y el personal solo los escribe el administrador y el
  resto se deniega por defecto.
- **Diseño "Obsidian & Gold"**, tema claro y oscuro, idioma español y logo de calavera sobre fondo vintage.

## Stack

- **Framework:** Flutter (Dart), Material 3, Provider para el estado.
- **Backend:** Firebase Authentication y Cloud Firestore.
- **Paquetes:** google_fonts, table_calendar, intl, image_picker.
- **Tests:** flutter_test, con 78 tests unitarios de modelos y errores de
  autenticación y 2 tests de widget de la pantalla de reserva cancelada,
  80 tests en total.

## Estructura del proyecto

```text
lib/
├── controllers/   # Estado de autenticación y tema (Provider)
├── core/theme/    # Paleta de colores Obsidian & Gold
├── models/        # Cita, servicio, personal, día libre y usuario
├── navigation/    # AuthWrapper, decide login o navegación por rol
├── screens/
│   ├── admin/     # Panel, citas, personal, usuarios y días libres
│   ├── auth/      # Login y registro
│   ├── booking/   # Reserva, mis citas, historial y cancelación
│   ├── home/      # Inicio del cliente
│   ├── services/  # Listado y formulario de servicios
│   └── shared/    # Navegación, detalle de cita, perfiles y ajustes
├── services/      # Acceso a Firebase Auth y Firestore por dominio
├── widgets/       # Diálogo de cambio de rol
└── main.dart      # Arranque, Firebase, tema e idioma
test/              # Tests unitarios y de widget
docs/              # Arquitectura de Firestore y enlace al diseño Figma
firestore.rules    # Reglas de seguridad por rol
```

## Cómo ejecutarla en tu PC

Necesitas Flutter instalado y acceso a un proyecto Firebase propio. La
configuración de Firebase no se sube al repositorio: `lib/firebase_options.dart`,
`google-services.json` y `GoogleService-Info.plist` están excluidos en
`.gitignore` y los genera FlutterFire con tu proyecto. Sin ese paso la app
no compila desde un clon, es intencionado para no publicar configuración de
un entorno concreto.

```bash
git pull
flutter pub get
dart pub global activate flutterfire_cli
flutterfire configure
flutter analyze
flutter test
flutter run
```

`flutterfire configure` te pedirá iniciar sesión con tu cuenta y elegir tu
proyecto Firebase, y generará `lib/firebase_options.dart` en tu copia local.
Los usuarios y contraseñas viven en Firebase Auth de ese proyecto, nunca en
el código ni en este README. El primer administrador se crea registrándose
en la app y cambiando su rol a `admin` en el documento del usuario en
Firestore.

## Integración continua

GitHub Actions ejecuta `flutter analyze` y `flutter test` en cada push a
`main` y en cada pull request. Como `lib/firebase_options.dart` no está en
el repo, el workflow genera un stub sin credenciales reales solo para que
el análisis estático pueda compilar `main.dart`. Ese stub no sirve para
ejecutar la app y no contiene claves válidas.

## Licencia

MIT. Ver `LICENSE`.
