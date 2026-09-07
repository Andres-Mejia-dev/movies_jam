# Documentación Técnica — Movies Jam

**Repositorio:** https://github.com/Andres-Mejia-dev/movies_jam

## 1. Descripción general del sistema

Movies Jam es una aplicación cliente multiplataforma que consume la API pública REST de **TheMovieDB (TMDB)** para mostrar catálogos de películas (populares, mejor calificadas, próximos estrenos), permitir búsquedas y visualizar el detalle de cada título. Está construida con **Flutter**, lo que le permite compilarse desde una única base de código hacia Android, iOS, Web, Windows, macOS y Linux (evidenciado por la presencia de las carpetas `android/`, `ios/`, `web/`, `windows/`, `macos/`, `linux/` en el repositorio).

## 2. Arquitectura general

```
┌──────────────────────────────┐
│        UI (Widgets)          │  Pantallas: Listado, Búsqueda, Detalle
├──────────────────────────────┤
│   Gestión de estado (State)  │  Provider / Bloc / Riverpod (según implementación del equipo)
├──────────────────────────────┤
│   Capa de dominio / modelos  │  Entidades: Movie, MovieDetail, Genre, etc.
├──────────────────────────────┤
│   Repositorio / Servicios    │  Abstrae el acceso a datos
├──────────────────────────────┤
│   Cliente HTTP (dio/http)    │  Llamadas REST a la API de TMDB
├──────────────────────────────┤
│  Configuración de entorno    │  .env / .env.template (API key)
└──────────────────────────────┘
              │
              ▼
   API REST TheMovieDB (externa)
```

Esta arquitectura por capas favorece la separación de responsabilidades: la UI no conoce los detalles de la API, y el repositorio puede sustituirse (por ejemplo, por un mock) para pruebas sin afectar el resto del sistema.

## 3. Tecnologías utilizadas y justificación técnica

| Tecnología / Herramienta | Rol en el proyecto | Justificación |
|---|---|---|
| **Flutter (Dart)** | Framework principal de desarrollo | Permite compilar una sola base de código a múltiples plataformas (Android, iOS, Web, Desktop), reduciendo tiempo y costo de desarrollo frente a mantener bases de código nativas separadas. Cuenta con un motor de renderizado propio (Skia) que garantiza consistencia visual entre plataformas. |
| **Dart** | Lenguaje de programación | Lenguaje moderno, tipado, optimizado para UI reactiva; es el lenguaje nativo de Flutter, con soporte de hot reload que agiliza el desarrollo iterativo. |
| **API REST de TheMovieDB (TMDB)** | Fuente de datos de películas | Es una API gratuita, ampliamente documentada y mantenida por una comunidad activa, con un catálogo extenso y actualizado de películas, evitando la necesidad de construir y mantener una base de datos propia de contenido audiovisual. |
| **Variables de entorno (`.env` / `.env.template`)** | Gestión segura de credenciales | Evita exponer la API key de TMDB directamente en el código fuente versionado en GitHub (buena práctica de seguridad); `.env.template` documenta qué variables se requieren sin filtrar valores reales. |
| **Git / GitHub** | Control de versiones y colaboración | Permite el trabajo simultáneo del equipo, historial de cambios, revisión de código mediante Pull Requests y centralización de la documentación del proyecto. |
| **`flutter_test` / `integration_test`** | Pruebas automatizadas | Frameworks oficiales del ecosistema Flutter, con soporte directo del SDK, sin necesidad de herramientas de terceros para pruebas unitarias y de integración básicas. |
| **`analysis_options.yaml`** | Reglas de análisis estático (linting) | Presente en el repositorio; ayuda a mantener consistencia de estilo y detectar errores comunes antes de tiempo de ejecución. |
| **`pubspec.yaml` / `pubspec.lock`** | Gestión de dependencias | Declaran de forma reproducible las librerías utilizadas y sus versiones exactas, asegurando builds consistentes entre distintos miembros del equipo y entornos (desarrollo, CI). |

## 4. Estructura del repositorio

| Carpeta / archivo | Propósito |
|---|---|
| `lib/` | Código fuente principal de la aplicación (pantallas, modelos, servicios, lógica de negocio) |
| `android/`, `ios/`, `web/`, `windows/`, `macos/`, `linux/` | Configuración específica de cada plataforma generada/gestionada por Flutter |
| `.env.template` | Plantilla de variables de entorno requeridas (API key de TMDB) |
| `.gitignore` | Exclusión de archivos sensibles o generados (incluyendo el `.env` real) del control de versiones |
| `.metadata` | Metadatos internos de Flutter sobre la versión del SDK utilizada |
| `analysis_options.yaml` | Configuración de reglas de linting/análisis estático |
| `pubspec.yaml` / `pubspec.lock` | Definición y bloqueo de dependencias del proyecto |
| `README.md` | Instrucciones básicas de configuración inicial |

## 5. Flujo de datos típico

1. El usuario interactúa con una pantalla (por ejemplo, el listado de populares).
2. La capa de estado solicita los datos al repositorio correspondiente.
3. El repositorio invoca al servicio HTTP, que construye la petición hacia el endpoint de TMDB usando la API key almacenada en `.env`.
4. TMDB responde con un JSON que es deserializado a los modelos de dominio (`Movie`, `MovieDetail`, etc.).
5. El estado se actualiza y la UI se reconstruye automáticamente reflejando los nuevos datos (o el estado de error/carga correspondiente).

## 6. Consideraciones de seguridad

- La API key de TMDB nunca debe subirse al repositorio en texto plano; por ello el `.env` real está (o debería estar) incluido en `.gitignore`.
- Se recomienda rotar la API key si en algún momento se expone accidentalmente en un commit.
- Al ser una app consumidora de una API pública de solo lectura, el riesgo de seguridad se concentra principalmente en la protección de la credencial y en la validación de las respuestas recibidas (evitar renderizar HTML/JS no controlado si en el futuro se muestran reseñas de usuarios).

## 7. Requisitos no funcionales considerados

| Atributo | Consideración |
|---|---|
| Rendimiento | Uso de listas paginadas (scroll infinito) en lugar de cargar el catálogo completo de una sola vez |
| Usabilidad | Interfaz basada en los widgets nativos de Material/Cupertino de Flutter, coherente entre plataformas |
| Mantenibilidad | Separación en capas (UI / estado / dominio / datos) que facilita agregar nuevas fuentes de datos o pantallas |
| Portabilidad | Un único código base compilable a 6 plataformas distintas |
| Disponibilidad | Dependiente de la disponibilidad de la API externa de TMDB; se recomienda manejo explícito de errores y reintentos |
