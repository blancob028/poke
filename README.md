# Poke — Lista de Pokémons Favoritos

Aplicación Flutter para gestionar una lista de pokémons favoritos. Prueba técnica para Front End Developer (Flutter).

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
| **Material Design** | Design system de la UI. |

*Nota:* El stack esperado por la prueba incluye Riverpod y Freezed; el proyecto puede migrar o complementar con ellos según se avance.

---

## Cómo ejecutar el proyecto

### Requisitos previos

- **Flutter SDK** 3.11 o superior (canal estable recomendado).
- **Dart** 3.x.
- Cuenta/configuración para **PokeAPI** (no requiere API key; opcionalmente base URL en `.env`).

### Configuración

1. **Clonar el repositorio**
   ```bash
   git clone <url-del-repositorio>
   cd poke
   ```

2. **Variables de entorno**  
   Crear un archivo `.env` en la raíz del proyecto si la app usa `AppEnvironment` (ej. para `API_DEV` / `API_PRO`). Ejemplo:
   ```env
   API_DEV=https://pokeapi.co/api/v2
   API_PRO=https://pokeapi.co/api/v2
   ```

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

- **Código:** `lib/` — `main.dart` y `lib/src/` (core, ui).
- **Assets:** `assets/images/`, `assets/svgs/`, `assets/fonts/` (Poppins, iconos).
- **L10n:** `lib/src/core/l10n/` (ARB); código generado en `lib/src/core/l10n/gen/`.

---

## Arquitectura

El proyecto está organizado para escalar hacia **Clean Architecture**, con una separación clara entre capas compartidas y UI.

### Estructura actual

```
lib/
├── main.dart
└── src/
    ├── core/                    # Compartido: constantes, rutas, l10n
    │   ├── constants/           # AppGlobal, AppIcons, AppEnvironment
    │   ├── l10n/                # app_en.arb, app_es.arb + gen/
    │   └── routing/             # AppRoute, AppPages
    └── ui/
        └── views/               # Pantallas (Home, Region, Favorites, Profile)
```

- **Core:** Constantes globales (`AppGlobal`), iconos y tipos (`AppIcons`), configuración de entorno (`AppEnvironment`), rutas centralizadas (`AppRoute`, `AppPages`) y localización (ARB ES/EN).
- **UI / Presentation:** Vistas bajo `lib/src/ui/views/` (Home, Region, Favorites, Profile), exportadas desde `views.dart`. Cada vista es una pantalla asociada a una ruta en `AppPages`.

### Evolución prevista

- **Data:** Repositorios y fuentes de datos (Dio hacia PokeAPI), modelos (por ejemplo con Freezed).
- **Domain:** Entidades y casos de uso si se requiere desacoplar la lógica de negocio.
- **Estado:** GetX en uso; se puede integrar Riverpod con anotaciones según el stack objetivo.

La navegación se realiza por nombre de ruta usando `AppRoute` y el mapa `AppPages.routes`.

---

## Uso de IA en el proyecto

*(Completar según tu experiencia durante la prueba.)*

- **Herramientas:** p. ej. Cursor, GitHub Copilot, ChatGPT.
- **Uso:** generación de boilerplate, refactors, tests, documentación, revisión de convenciones.
- **Reglas (Cursor):** en `.cursor/rules/` (ej. `proyecto-poke-contexto.mdc` para contexto del proyecto, `traducciones-arb.mdc` para l10n ES/EN).
- **Límites:** qué decisiones y código son propios y cuáles asistidos por IA, para transparencia en la evaluación.

---

## Seguridad

- **HTTPS:** Todas las llamadas a PokeAPI se realizan por HTTPS; la URL base puede configurarse vía `.env` sin hardcodear secretos.
- **Variables de entorno:** Uso de `flutter_dotenv` y `AppEnvironment` para no exponer URLs o config sensible en el código.
- **Datos externos:** Validar y tipar las respuestas de la API (modelos inmutables, manejo de nulls) para evitar errores en runtime y posibles inyecciones en la UI.
- **Errores:** Manejo de fallos de red y respuestas erróneas (try/catch, mensajes controlados al usuario, sin volcar stack traces en producción).
- **Almacenamiento local (Hive):** Guardar solo IDs o datos necesarios para favoritos; no persistir datos sensibles del usuario. Considerar cifrado si en el futuro se almacenara información personal.

---

## Licencia

*(Indicar si el proyecto es de uso libre o bajo alguna licencia específica.)*
