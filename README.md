# Negocios de mi barrio

App Flutter para ubicar en un mapa los negocios del barrio, con su dirección y horario. Se entra con una cuenta de correo y contraseña. Hoy funciona en Android; iOS vendrá después.

## Cómo ejecutarla

1. Crea una clave de *Maps SDK for Android* en Google Cloud y agrégala a `android/local.properties` (este archivo no se sube a Git):

   ```properties
   MAPS_API_KEY=tu_clave
   ```

   Sin la clave la app abre, pero el mapa sale en blanco.

2. Instala dependencias y ejecuta:

   ```sh
   flutter pub get
   flutter run -t lib/main_development.dart   # datos de ejemplo, sin Firebase
   flutter run                                # datos reales de Firestore
   ```

   Con los datos de ejemplo hay una cuenta por rol, todas con la clave `demo1234`: `demo@ejemplo.com` (super admin), `admin@ejemplo.com` y `usuario@ejemplo.com`. En esta versión la sesión se pierde al cerrar la app; con Firebase se conserva hasta que el usuario la cierra.

### Preparar Firebase

La versión con datos reales necesita, en la consola de Firebase:

1. **Authentication**: habilitar el proveedor *Correo electrónico/contraseña*.
2. **Firestore Database**: crear la base (es distinta de Realtime Database) y publicar `firestore.rules`, pegándolo en la pestaña *Reglas* o con `firebase deploy --only firestore:rules`.
3. **Primer super admin**: entrar una vez a la app con tu cuenta, abrir en Firestore el documento de la colección `users` que tenga tu correo y cambiar el campo `role` de `user` a `superAdmin`, con esa misma mayúscula. Solo hace falta una vez: los demás roles se asignan desde la app.

### Roles

| Rol | En Firestore | Qué puede hacer |
|---|---|---|
| Usuario | `user` | Consultar los negocios. Es el rol de toda cuenta nueva. |
| Administrador | `admin` | Además, agregar, corregir, eliminar y restaurar negocios. |
| Super admin | `superAdmin` | Además, cambiar el rol de los usuarios y desactivar o reactivar sus cuentas. |

- La gestión está en la pestaña **Administrar**, que solo ven los administradores y los super admins. `firestore.rules` aplica los mismos permisos en el servidor.
- Nada se borra: eliminar un negocio o desactivar una cuenta cambia su campo `status` a `inactive`. La app oculta los negocios eliminados, pero las reglas no impiden que una cuenta activa los lea.
- Nadie puede cambiar su propio rol o estado. Así siempre queda al menos un super admin.

Los formatos de las colecciones están en `lib/data/models/`, en `business_document.dart` y `user_document.dart`.

## Estructura

Sigue la [guía de arquitectura oficial de Flutter](https://docs.flutter.dev/app-architecture/guide): MVVM, con la interfaz organizada por funcionalidad y los datos por tipo.

```text
lib/
  main.dart               Entrada de producción (Firebase)
  main_development.dart   Entrada de desarrollo (sin Firebase)
  app.dart                MaterialApp: tema, idioma y rutas
  config/                 Dependencias por entorno y constantes
  routing/                Rutas de la app (go_router)
  l10n/                   Textos en español; `generated/` se crea solo
  domain/models/          Business, OpeningHours, UserAccount y sus roles, entre otros, sin Flutter ni Firebase
  data/
    models/               Conversión entre Firestore y el dominio
    repositories/         Contratos de negocios, usuarios y sesión, y sus implementaciones
  ui/
    core/                 Tema y widgets compartidos
    auth/                 Inicio de sesión, registro y recuperar contraseña
    account/              Aviso de cuenta cargando o desactivada
    admin/                Gestión de negocios y usuarios
    home/                 Pantalla principal y navegación inferior
    profile/              Datos del usuario y su edición
    businesses/           Mapa, tarjeta y formulario para agregar o corregir negocios
      view_models/        Estado de las pantallas
      widgets/            Pantallas y sus partes
test/                     Mismo orden que lib/
```

Reglas para mantenerla ordenada:

- `domain` no importa nada de `data` ni de `ui`.
- Los widgets hablan con su *view model*, y el *view model* con el repositorio. Solo `data/`, `config/` y `main.dart` conocen Firebase.
- Una funcionalidad nueva es una carpeta nueva en `ui/`, con su `view_models/` y sus `widgets/`.
- Los textos visibles van en `lib/l10n/app_es.arb`.

## Antes de subir cambios

```sh
dart format lib test
flutter analyze
flutter test
```
