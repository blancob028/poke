# Poke — Lista de Pokémons Favoritos

Aplicación Flutter para gestionar una lista de pokémons favoritos. Prueba técnica para Front End Developer (Flutter).

El proyecto está en un **repositorio de GitHub**; para compartir la prueba, clona el repo y sigue las instrucciones de ejecución más abajo.

---

## Tarea: Front End Developer (Flutter)

La prueba consiste en desarrollar una **lista de pokémons favoritos**. Las especificaciones de diseño están en el siguiente enlace de Figma:

**[Figma — Pokédex](https://www.figma.com/design/edU7Pms8bvosgSYW23yOds/Pok%C3%A9dex?node-id=0-1&p=f&t=eLnv7ozyODzODGOG-0)**

### Diseño (Figma)

En el Figma encontrarás dos secciones:

- **Flow**: Muestra toda la navegación de la aplicación y qué debe mostrarse en cada pantalla.
- **Components**: Incluye todos los assets necesarios para la prueba y el design system.

### Animaciones

Las animaciones quedan a criterio del desarrollador. Algunas ideas:

- Animar la pokebola en momentos de carga
- Transiciones entre pantallas
- Skeletons durante la carga de datos

### Tecnología y datos

- La aplicación debe estar hecha con **Flutter** (framework utilizado en Global66).
- Los datos se obtienen de **[PokeAPI](https://pokeapi.co/)**. Solo se requieren dos llamadas:

| Descripción              | Método | Endpoint                                      |
|--------------------------|--------|-----------------------------------------------|
| Lista de pokémons        | GET    | `https://pokeapi.co/api/v2/pokemon`           |
| Información de un pokémon| GET    | `https://pokeapi.co/api/v2/pokemon/${name}`   |

**Nota:** No es una prueba de Backend. No hace falta crear servidor para guardar o consumir datos adicionales.

### Funcionalidades implementadas

- **Splash:** Pantalla de carga con animación; decide si mostrar onboarding o ir al Main.
- **Onboarding (Welcome):** Flujo de bienvenida con imágenes; se puede marcar como visto (Hive) para no mostrarlo de nuevo.
- **Pokedex (Home):** Lista de pokémons desde PokeAPI con scroll infinito, búsqueda por nombre, filtro por tipo, caché local (Hive) de los primeros resultados, FAB para volver arriba.
- **Favoritos:** Lista de pokémons marcados como favoritos; persistencia en Hive.
- **Detalle de pokémon:** Información completa (tipos, estadísticas con gráficos fl_chart), opción de añadir/quitar de favoritos.
- **Regiones y Perfil:** Pantallas placeholder (“muy pronto”) con diseño coherente con el resto de la app.
- **i18n:** Español e inglés (ARB en `lib/src/core/l10n/`); tema claro/oscuro según sistema.

### Capturas de pantalla

Las imágenes de la aplicación están en la carpeta [`sources/`](sources/).

| Splash | Welcome (1) | Welcome (2) |
|--------|-------------|-------------|
| ![Splash](sources/splash.png) | ![Welcome 1](sources/welcome-1.png) | ![Welcome 2](sources/welcome-2.png) |

*Welcome: onboarding "Todos los Pokémon en un solo lugar" y "Mantén tu Pokédex actualizada".*

| Pokedex | Filtro por tipo | Detalle de Pokémon |
|---------|-----------------|--------------------|
| ![Pokedex](sources/pokedex.png) | ![Filtro](sources/filtro.png) | ![Detalle](sources/detalle-pokemon.png) |

| Estadísticas | Favoritos | Regiones |
|--------------|-----------|----------|
| ![Estadísticas](sources/detalle-estadisticas.png) | ![Favoritos](sources/favoritos.png) | ![Regiones](sources/regiones.png) |

| Perfil |
|--------|
| ![Perfil](sources/perfil.png) |

---

## Requerimientos de evaluación

Se evaluará lo siguiente:

- Crear proyecto Flutter y subirlo a un repositorio en GitHub para compartir la prueba.
- **UI**: Buena implementación de los elementos de interfaz (código y resultado visual).
- **Arquitectura**: Buena arquitectura y diseño de código (Clean Architecture).
- **Buenas prácticas (Clean Code)**:
  - Principios KISS, DRY, SOLID, etc.
  - Patrones de diseño.
  - Unit testing.
  - Seguridad.
  - *Nice to have:* I18N (app en español e inglés).

---

## Resumen: tecnologías y decisiones técnicas

Resumen de las elecciones tomadas y el razonamiento detrás:

- **GetX (en lugar de Riverpod):** Se usó GetX para navegación, estado reactivo (Obx) e inyección de dependencias (Bindings). Permite un flujo MVVM claro sin boilerplate extra; el proyecto puede migrar a Riverpod más adelante si se desea.
- **Arquitectura en capas (Clean Architecture):** Separación entre **data** (repositorios, servicios API y local), **core** (constantes, rutas, l10n) y **ui** (vistas, view models, widgets). La UI solo conoce ViewModels; los ViewModels dependen de repositorios, no de servicios directamente.
- **MVVM:** Cada pantalla tiene View + ViewModel + Binding. El Binding registra servicios y repositorios y crea el ViewModel; la View es pasiva y solo muestra estado. Facilita tests y cambios de UI.
- **Servicios por feature:** En lugar de un único servicio API gigante, hay `ApiHomeService`, `ApiDetailService`, etc., que usan el `ApiService` base (Dio). Así cada pantalla tiene un contrato claro y se puede testear o sustituir por mocks.
- **Hive para persistencia:** Favoritos y caché de lista se guardan en Hive (box `poke_box`). Decodificación/codificación JSON en isolate (`compute`) para no bloquear la UI.
- **l10n con ARB:** Español e inglés con archivos `app_es.arb` y `app_en.arb`; código generado en `lib/src/core/l10n/gen/`. Permite escalar a más idiomas y mantener textos fuera del código.
- **Material 3 y tema:** Un solo `AppTheme` con `Brightness.light`/`dark` y `ColorScheme.fromSeed` para consistencia visual y soporte de tema del sistema.

---

## Stack utilizado

| Tecnología | Uso en el proyecto |
|------------|--------------------|
| **Flutter** | Framework principal (SDK ^3.11). |
| **Dio** | Cliente HTTP para llamadas a PokeAPI. |
| **Get** | Navegación y estado (GetX). |
| **flutter_localizations + intl** | Soporte i18n. |
| **l10n (ARB)** | Traducciones ES/EN en `lib/src/core/l10n/`. |
| **Hive (hive_ce)** | Persistencia local (ej. favoritos). |
| **flutter_dotenv** | Variables de entorno (API base URL). |
| **shimmer** | Efectos de carga/skeletons. |
| **fl_chart** | Gráficos (estadísticas en detalle de pokémon). |
| **Material Design** | Design system de la UI (Material 3, tema claro/oscuro). |

*Nota:* El stack esperado por la prueba incluye Riverpod y Freezed; el proyecto puede migrar o complementar con ellos según se avance.

---

## Implementación UI

La interfaz se ha implementado con foco en **código mantenible** y **resultado visual** alineado al diseño:

- **Design system:** Material 3 (`AppTheme`), paleta derivada de `ColorScheme.fromSeed`, fuentes Poppins y familia de iconos custom (`AppIcons`). Tema claro/oscuro según preferencia del sistema.
- **Widgets reutilizables:** Componentes en `lib/src/ui/widgets/` (AppBar, botones, chips de tipo, tarjeta de pokémon, loader, sheet de filtros, etc.) para evitar duplicación y mantener consistencia.
- **Pantallas:** Views delgadas que delegan lógica en ViewModels; uso de `Obx` para reactividad y estados de carga/error. Detalle de pokémon con gráficos (fl_chart) y chips de tipos; Home con lista, búsqueda, filtros y FAB para subir.
- **Carga y feedback:** Shimmer/skeletons donde aplica; loader animado en Splash; manejo de estados vacíos (sin resultados, sin favoritos) con mensajes y assets (ej. `not_found.png`, `very_soon.png`).

---

## Buenas prácticas (Clean Code) y patrones de diseño

### Principios aplicados

- **KISS:** Pantallas con una responsabilidad clara; servicios API que exponen métodos concretos (ej. `getPokemons`, `getPokemonDetail`); constantes centralizadas en `core/constants/`.
- **DRY:** Widgets reutilizables para textos, iconos, botones y tarjetas; lógica de negocio en repositorios y ViewModels, no duplicada en vistas; extensiones de contexto (`context_extension`) para l10n, colores y tipografía.
- **SOLID:**
  - **S (Single Responsibility):** Cada Repository atiende un ámbito (Home, Favorites, Detail…); cada Api*Service encapsula los endpoints de una feature.
  - **O (Open/Closed):** Nuevas pantallas se añaden con nuevo View/ViewModel/Binding y una entrada en `AppRoute`/`AppPages` sin modificar las existentes.
  - **D (Dependency Inversion):** ViewModels dependen de abstracciones (repositorios inyectados); los Bindings inyectan implementaciones concretas (Get.lazyPut).
  - **L e I:** Interfaces implícitas por contrato (repositorios con métodos bien definidos); no se fuerzan jerarquías innecesarias.

### Patrones de diseño

- **MVVM:** Separación View / ViewModel; la View solo pinta estado y envía eventos; el ViewModel orquesta repositorios y expone estado reactivo (GetX).
- **Repository:** Capa entre UI y fuentes de datos; `HomeRepository` usa `ApiHomeService` y `HiveService` y devuelve datos ya listos para la UI.
- **Dependency Injection:** GetX Bindings registran servicios y repositorios; los ViewModels se construyen con `Get.find<>()` en el Binding. Servicios globales (ApiService, HiveService) se registran en `main.dart`.
- **Service layer:** ApiService base (Dio) + servicios por feature que encapsulan rutas y parámetros de PokeAPI.
- **Singleton (GetxService):** ApiService y HiveService son GetxService registrados una vez al inicio.

---

## Cómo ejecutar el proyecto

A continuación se detallan las **instrucciones para correr el proyecto** en local.

### Requisitos previos

- **Flutter SDK** 3.11 o superior (canal estable recomendado).
- **Dart** 3.x.

### Configuración

1. **Clonar el repositorio**
   ```bash
   git clone https://github.com/blancob028/poke
   cd poke
   ```

2. **Variables de entorno**  
   Crear un archivo `.env` en la raíz del proyecto. La app usa `AppEnvironment.apiPoke` (lectura desde `API_DEV` o `API_PRO` según `AppGlobal.PRO`). Ejemplo:
   ```env
   API_DEV=https://pokeapi.co
   API_PRO=https://pokeapi.co
   ```
   La base URL se usa en `ApiService` (Dio); no se requiere API key para PokeAPI.

3. **Dependencias y generación de código**
   ```bash
   flutter pub get
   flutter gen-l10n
   ```

4. **Ejecutar**
   ```bash
   flutter run
   ```
   Para un dispositivo o emulador concreto: `flutter run -d <device_id>`.

### Estructura de carpetas relevante

- **Código:** `lib/` — `main.dart` y `lib/src/` (core, data, ui).
- **Assets:** `assets/images/` (onboarding_1/2, not_found, very_soon), `assets/fonts/` (Poppins en `poppins/`, `app_icons.ttf` para iconos custom). Declarados en `pubspec.yaml`.
- **L10n:** `lib/src/core/l10n/` (ARB ES/EN); código generado en `lib/src/core/l10n/gen/`. Configuración en `l10n.yaml` (raíz).

---

## Arquitectura

A continuación se explica la **arquitectura utilizada** en el proyecto.

El proyecto está organizado para **Clean Architecture** con **MVVM** y GetX: capa de datos (repositorios, servicios API y local), core compartido y presentación (views, view models, bindings).

### Estructura del proyecto

```
lib/
├── main.dart
└── src/
    ├── core/                         # Compartido
    │   ├── constants/                # AppGlobal, AppIcons, AppAssets, AppEnvironment, AppColors
    │   ├── extensions/               # context_extension (l10n, color, font)
    │   ├── l10n/                     # app_en.arb, app_es.arb
    │   │   └── gen/                  # Código generado (flutter gen-l10n)
    │   ├── routing/                  # AppRoute, AppPages (GetPage + appNav para nested)
    │   └── utils/                    # AppUtil (helpers, tipos Poke)
    ├── data/
    │   ├── repositories/             # Por pantalla/feature
    │   │   ├── splash_repository.dart
    │   │   ├── welcome_repository.dart
    │   │   ├── detail_repository.dart
    │   │   └── main/
    │   │       ├── main_repository.dart
    │   │       ├── home_repository.dart
    │   │       ├── region_repository.dart
    │   │       ├── favorites_repository.dart
    │   │       └── profile_repository.dart
    │   └── services/
    │       ├── api/
    │       │   ├── api_service.dart           # Cliente Dio base (GetxService)
    │       │   ├── api_splash_service.dart
    │       │   ├── api_welcome_service.dart
    │       │   ├── api_detail_service.dart
    │       │   └── main/
    │       │       ├── api_main_service.dart
    │       │       ├── api_home_service.dart
    │       │       ├── api_region_service.dart
    │       │       ├── api_favorites_service.dart
    │       │       └── api_profile_service.dart
    │       └── local/
    │           └── hive_services.dart        # Hive (poke_box): all_pokemon, favorites, show_welcome
    └── ui/
        ├── themes/                   # AppTheme (Material 3, light/dark)
        ├── views/
        │   ├── others/               # Flujo inicial y detalle
        │   │   ├── splash/           # SplashView, SplashViewModel, SplashBinding
        │   │   ├── welcome/          # WelcomeView (onboarding)
        │   │   └── detail/           # DetailView (detalle de pokémon, stats, favorito)
        │   └── main/                 # Shell con bottom navigation
        │       ├── main_view.dart, main_view_model.dart, main_binding.dart
        │       └── views/
        │           ├── home/         # Lista pokémons, búsqueda, filtros, infinite scroll
        │           ├── region/       # Regiones (placeholder / muy pronto)
        │           ├── favorites/    # Lista de favoritos (Hive)
        │           └── profile/      # Perfil (placeholder / muy pronto)
        └── widgets/                  # Reutilizables
            ├── appbar_widget.dart
            ├── icon_widget.dart, icon_button_widget.dart
            ├── text_widget.dart, text_button_widget.dart
            ├── form_widget.dart
            ├── pokemon_card_widget.dart
            ├── type_chip_widget.dart
            ├── filter_sheet_widget.dart
            └── poke_loader_widget.dart
```

- **Core:** Constantes (`AppGlobal`, `AppIcons`, `AppEnvironment`), rutas (`AppRoute`, `AppPages`), l10n (ARB), extensiones de contexto y utilidades.
- **Data:** `ApiService` (Dio) y servicios por feature (`ApiHomeService`, `ApiDetailService`, etc.); `HiveService` para caché y favoritos. Repositorios inyectan estos servicios y son usados por los ViewModels.
- **UI:** Cada pantalla sigue MVVM: **View** (Stateless/StatefulWidget), **ViewModel** (GetxController), **Binding** (GetX Bindings que registran servicios, repos y view model). La navegación anidada del Main (Home, Region, Favorites, Profile) usa `AppPage.appNav`.

### Pantallas y rutas

| Ruta | Pantalla | Descripción |
|------|----------|-------------|
| `/` | Splash | Carga inicial, PokeLoader; redirige a Welcome o Main. |
| `/welcome` | Welcome | Onboarding (imágenes y flujo de bienvenida). |
| `/main` | Main | Shell con bottom nav (Pokedex, Regiones, Favoritos, Perfil). |
| `/main/home` | Home | Lista de pokémons (PokeAPI), búsqueda, filtros, scroll infinito, FAB subir. |
| `/main/region` | Region | Regiones (placeholder). |
| `/main/favorites` | Favorites | Lista de favoritos guardados en Hive. |
| `/main/profile` | Profile | Perfil (placeholder). |
| `/main/pokemon-detail` | Detail | Detalle de un pokémon (stats con fl_chart, tipos, favorito). |

Rutas definidas en `AppRoute`; páginas en `AppPages.routes` (rutas de nivel raíz) y `AppPage.appNav` (rutas anidadas dentro de `/main`).

### Inicialización en `main.dart`

1. `WidgetsFlutterBinding.ensureInitialized()`.
2. Carga de `.env` con `dotenv.load(fileName: '.env')`.
3. Registro asíncrono de servicios globales: `Get.putAsync<HiveService>(() => HiveService().init())` y `Get.putAsync<ApiService>(() => ApiService().init())`.
4. `runApp(MyApp())` con `GetMaterialApp`, tema (light/dark), l10n, y `getPages: AppPage.routes`, `initialRoute: AppRoute.initial`.

Los Bindings de cada pantalla usan `Get.find<ApiService>()` y `Get.find<HiveService>()`; no se registran Dio ni ApiService en los Bindings.

### Evolución prevista

- **Domain:** Entidades y casos de uso si se desacopla más la lógica de negocio.
- **Modelos:** Actualmente se usan `Map<String, dynamic>`; se puede introducir modelos inmutables (p. ej. Freezed).
- **Estado:** GetX en uso; posible integración de Riverpod según el stack objetivo.

---

## Unit testing

- **Ubicación:** `test/`.
- **Estado actual:** El proyecto incluye `widget_test.dart` con el test por defecto de Flutter. Se recomienda ampliar con:
  - **Tests unitarios** de ViewModels y repositorios (inyectando mocks de ApiService/HiveService).
  - **Tests de widgets** de componentes reutilizables (p. ej. `PokemonCardWidget`, `TypeChipWidget`) y/o pantallas clave (`SplashView`, `HomeView`).
- **Ejecución:** `flutter test`.

---

## Uso de IA en el proyecto

Se usó IA como apoyo durante el desarrollo. Detalle para transparencia en la evaluación:

- **Herramientas:** Cursor (y, si aplica, GitHub Copilot o ChatGPT) para generación de código, refactors y documentación.
- **Cómo se usó:**
  - **Boilerplate:** Estructura de pantallas MVVM (View, ViewModel, Binding), definición de rutas y Bindings.
  - **Refactors y convenciones:** Mantener nombres consistentes, secciones en servicios/repos (`///-| METHODs |-///`), uso de extensiones y constantes.
  - **Documentación:** Redacción y ampliación del README, comentarios en código donde aclaran intención.
  - **L10n:** Reglas para añadir claves en ARB (posición, descripciones en inglés, solo valores en español).
- **Rules (Cursor):** En `.cursor/rules/`:
  - **proyecto-poke-contexto.mdc:** Contexto del proyecto (stack, main, servicios en Get, estructura lib/, convenciones de Bindings y rutas).
  - **traducciones-arb.mdc:** Cómo agregar traducciones en `app_en.arb` y `app_es.arb` (snake_case, último key con descripción, bloques `@key` solo en inglés).
  - **dart-dot-shorthands.mdc:** Uso de dot shorthand en Dart cuando el tipo es claro.
- **Límites:** Las decisiones de arquitectura (Clean Architecture, MVVM, GetX, Hive, capas de seguridad) y la lógica de negocio son propias o consensuadas; la IA se usó para acelerar implementación y mantener coherencia. El código fue revisado y adaptado; no se usa tal cual sin revisión.

---

## Capas de seguridad

Se aplicaron las siguientes capas de seguridad y buenas prácticas:

1. **Comunicación (red)**  
   Todas las llamadas a PokeAPI se realizan por **HTTPS**. La URL base se configura vía `.env` (`API_DEV` / `API_PRO`) y se lee en `AppEnvironment.apiPoke`; no se hardcodean URLs ni secretos en el código.

2. **Configuración sensible**  
   Uso de **flutter_dotenv** y **AppEnvironment**: las variables de entorno se cargan al inicio en `main.dart` y se accede a ellas desde una única capa (constants). El archivo `.env` no se sube al repositorio (debe estar en `.gitignore`); cada desarrollador o entorno tiene su propio `.env`.

3. **Datos externos (API)**  
   Las respuestas de la API se tratan con **validación y tipado**: comprobación de tipos (`rawResults is List`), uso de `whereType<>`, valores por defecto y manejo de nulls. Los datos se exponen a la UI ya filtrados (p. ej. listas de mapas tipados) para reducir riesgo de errores en runtime y de inyección de contenido no esperado en la UI.

4. **Manejo de errores**  
   Llamadas a API y acceso a Hive envueltas en **try/catch**; mensajes controlados al usuario en pantalla (estados vacíos, errores de red) y **sin volcar stack traces** ni detalles internos en producción. Logs con `log()` en desarrollo para depuración.

5. **Almacenamiento local (Hive)**  
   En la box **poke_box** se guardan solo datos necesarios para la app: lista cacheada de pokémons, IDs/datos de favoritos y flag de onboarding. **No se persisten datos sensibles del usuario** (credenciales, datos personales). Si en el futuro se almacenara información personal, se recomienda valorar cifrado (ej. hive con encryption).

---

## Licencia

Este proyecto es de **uso libre**. Puedes usarlo, modificarlo y distribuirlo según tus necesidades.
