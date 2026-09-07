# Plan de Pruebas del Sistema — Movies Jam

**Proyecto:** Movies Jam (aplicación móvil en Flutter que consume la API de TheMovieDB)
**Repositorio:** https://github.com/Andres-Mejia-dev/movies_jam
**Versión del documento:** 1.0
**Fecha:** Septiembre 2026
**Equipo:** [Nombre del equipo — completar]

> Nota de alcance: este plan se elaboró a partir de la información pública del repositorio (README, estructura de carpetas de un proyecto Flutter estándar: `android`, `ios`, `web`, `windows`, `linux`, `macos`, `lib`, `.env.template`). Donde el detalle interno de pantallas/servicios no es visible públicamente, se documentan los módulos funcionales típicos de una app de catálogo de películas basada en TheMovieDB (listado, búsqueda, detalle, favoritos, configuración de API key) y se marcan como **[verificar con el equipo]** para que se ajusten a la implementación real antes de ejecutar las pruebas.

---

## 1. Objetivo del plan

Garantizar que la aplicación Movies Jam cumple los requisitos funcionales y no funcionales definidos por el equipo, mediante la ejecución sistemática de pruebas antes de cada entrega, dejando evidencia trazable de resultados, defectos y su resolución.

## 2. Alcance

**Incluye:**
- Módulo de configuración inicial (variables de entorno / API key de TheMovieDB).
- Módulo de listado de películas (populares, mejor calificadas, próximos estrenos).
- Módulo de búsqueda de películas.
- Módulo de detalle de película.
- Módulo de favoritos / lista personal (si aplica en la versión actual).
- Manejo de errores de red y estados vacíos.
- Compatibilidad multiplataforma (Android, iOS, Web, Windows).

**No incluye:**
- Pruebas de penetración o hacking ético (fuera del alcance académico).
- Pruebas de carga sobre la infraestructura de TheMovieDB (es un servicio de terceros).

## 3. Estrategia de pruebas

Se aplica un enfoque de **pirámide de pruebas**, combinando distintos niveles para maximizar cobertura con un costo de mantenimiento razonable:

| Tipo de prueba | Herramienta sugerida | Objetivo | Responsable | Frecuencia |
|---|---|---|---|---|
| **Pruebas unitarias** | `flutter_test`, `mockito` / `mocktail` | Validar lógica aislada: parsing de JSON de TMDB, modelos, funciones de formato (fechas, ratings), manejo del `.env` | Desarrollador que crea el módulo | En cada commit / PR (CI) |
| **Pruebas de integración** | `integration_test` de Flutter | Validar la comunicación entre capas: repositorio ↔ servicio HTTP ↔ API de TMDB (con mocks/stubs), navegación entre pantallas | Desarrollador + QA | Antes de cada merge a `main` |
| **Pruebas de interfaz / widget** | `flutter_test` (WidgetTester) | Verificar que los widgets se renderizan correctamente ante distintos estados (cargando, error, datos, vacío) | QA / Desarrollador | Por cada nueva pantalla o cambio visual |
| **Pruebas funcionales end-to-end** | Ejecución manual guiada + `integration_test` en dispositivo/emulador | Simular flujos reales del usuario de principio a fin | QA | Antes de cada release |
| **Pruebas de estrés / rendimiento** | Simulación manual (conexión lenta, listas largas, múltiples peticiones simultáneas) | Evaluar comportamiento ante paginación extensa, timeouts de la API, baja conectividad | QA | Antes de release mayor |
| **Pruebas de regresión** | Repetición del set de casos críticos (smoke tests) | Confirmar que nuevas funcionalidades no rompen lo existente | QA | Cada sprint / release |
| **Pruebas de compatibilidad** | Ejecución en distintos dispositivos/tamaños de pantalla/plataformas | Verificar consistencia visual y funcional en Android, iOS, Web | QA | Antes de release mayor |
| **Pruebas de aceptación de usuario (UAT)** | Validación con usuarios reales o el equipo docente/cliente | Confirmar que el sistema resuelve el problema planteado originalmente | Product Owner / equipo | Cierre de fase |

### 3.1 Criterios de entrada
- Código fusionado a la rama de pruebas sin errores de compilación.
- Variables de entorno (`.env`) configuradas correctamente con una API key válida de TMDB.

### 3.2 Criterios de salida
- 100 % de los casos de prueba críticos (prioridad Alta) ejecutados y aprobados.
- Cero defectos abiertos de severidad **Crítica** o **Alta**.
- Cobertura de pruebas unitarias ≥ 70 % en la capa de lógica de negocio (modelos y repositorios).

### 3.3 Ambiente de pruebas

| Elemento | Detalle |
|---|---|
| SDK | Flutter (canal estable) — versión indicada en `pubspec.yaml` / `.metadata` |
| Dispositivos | Emulador Android (API 30+), simulador iOS, Chrome (Flutter Web) |
| Backend externo | API REST de TheMovieDB (TMDB) — ambiente de producción del proveedor (no hay sandbox propio) |
| Configuración | Archivo `.env` derivado de `.env.template` con `TMDB_API_KEY` válida |
| Gestión de defectos | GitHub Issues del repositorio, con etiquetas `bug`, `severidad:alta/media/baja` |

---

## 4. Casos de prueba

Convención de identificadores: `CP-<módulo>-<consecutivo>`.

### 4.1 Módulo: Configuración inicial

| ID | Caso de prueba | Precondición | Pasos | Resultado esperado | Prioridad |
|---|---|---|---|---|---|
| CP-CFG-01 | Arranque con `.env` correctamente configurado | `.env` creado a partir de `.env.template` con API key válida | 1. Renombrar `.env.template` a `.env`.<br>2. Ingresar API key válida.<br>3. Ejecutar `flutter run`. | La app inicia y carga el listado de películas sin errores | Alta |
| CP-CFG-02 | Arranque sin archivo `.env` | No existe `.env` | 1. Eliminar/renombrar `.env`.<br>2. Ejecutar la app. | La app maneja el error de forma controlada (mensaje claro) en lugar de fallar sin explicación | Alta |
| CP-CFG-03 | API key inválida o vencida | `.env` con key incorrecta | 1. Configurar key inválida.<br>2. Ejecutar la app y navegar al listado. | Se muestra un mensaje de error legible (no un stacktrace crudo) | Media |

### 4.2 Módulo: Listado de películas

| ID | Caso de prueba | Pasos | Resultado esperado | Prioridad |
|---|---|---|---|---|
| CP-LIST-01 | Cargar listado de populares | 1. Abrir la app.<br>2. Ir a la pestaña/sección "Populares". | Se muestra una cuadrícula/lista de películas con póster, título y calificación | Alta |
| CP-LIST-02 | Scroll y paginación | 1. Desplazarse hasta el final de la lista visible. | Se cargan más resultados automáticamente (scroll infinito) sin duplicados | Alta |
| CP-LIST-03 | Cambio entre categorías (populares / mejor calificadas / próximos estrenos) | 1. Cambiar de pestaña/filtro. | El listado se actualiza según la categoría seleccionada | Media |
| CP-LIST-04 | Listado sin conexión a internet | 1. Desactivar la red.<br>2. Abrir/recargar el listado. | Se muestra un estado de error de red claro, con opción de reintentar | Alta |

### 4.3 Módulo: Búsqueda

| ID | Caso de prueba | Pasos | Resultado esperado | Prioridad |
|---|---|---|---|---|
| CP-SRCH-01 | Búsqueda con resultados | 1. Ingresar un título existente (ej. "Avatar"). | Se listan coincidencias relevantes | Alta |
| CP-SRCH-02 | Búsqueda sin resultados | 1. Ingresar texto sin coincidencias (ej. "zzxxqq"). | Se muestra un estado vacío amigable ("no se encontraron resultados") | Media |
| CP-SRCH-03 | Búsqueda con campo vacío | 1. Dejar el campo vacío y presionar buscar. | No se ejecuta una petición innecesaria; se mantiene el estado anterior o listado por defecto | Baja |
| CP-SRCH-04 | Caracteres especiales / inyección de texto | 1. Ingresar símbolos o scripts (`<script>`, `%%`, etc.). | La app no falla ni ejecuta el contenido; se trata como texto plano | Media |

### 4.4 Módulo: Detalle de película

| ID | Caso de prueba | Pasos | Resultado esperado | Prioridad |
|---|---|---|---|---|
| CP-DET-01 | Ver detalle desde el listado | 1. Tocar una película del listado. | Se navega al detalle mostrando sinopsis, fecha de estreno, calificación, género | Alta |
| CP-DET-02 | Volver al listado | 1. Desde el detalle, presionar "atrás". | Se regresa al listado conservando el scroll/estado previo | Media |
| CP-DET-03 | Película con datos incompletos (sin póster/sinopsis) | 1. Abrir una película con campos nulos en la API. | La UI maneja valores nulos con imagen/texto por defecto, sin romperse | Media |

### 4.5 Módulo: Favoritos (si aplica en la implementación actual)

| ID | Caso de prueba | Pasos | Resultado esperado | Prioridad |
|---|---|---|---|---|
| CP-FAV-01 | Agregar a favoritos | 1. Desde el detalle, presionar "agregar a favoritos". | La película aparece en la sección de favoritos | Alta |
| CP-FAV-02 | Quitar de favoritos | 1. Repetir la acción sobre una película ya marcada. | La película se elimina de la sección de favoritos | Alta |
| CP-FAV-03 | Persistencia de favoritos | 1. Marcar favoritos.<br>2. Cerrar y reabrir la app. | Los favoritos se mantienen entre sesiones | Media |

### 4.6 Pruebas de estrés / rendimiento

| ID | Caso de prueba | Pasos | Resultado esperado | Prioridad |
|---|---|---|---|---|
| CP-STR-01 | Paginación extensa | 1. Desplazarse continuamente cargando 20+ páginas de resultados. | La app no presenta fugas de memoria evidentes ni caídas de rendimiento notorias | Media |
| CP-STR-02 | Conexión lenta / inestable (throttling) | 1. Simular red 2G/3G con herramientas del emulador. | La app muestra indicadores de carga y no se congela | Media |
| CP-STR-03 | Múltiples búsquedas rápidas consecutivas | 1. Escribir y borrar rápidamente en el buscador varias veces. | Las peticiones anteriores se cancelan/ignoran correctamente (no hay resultados desordenados) | Baja |

### 4.7 Pruebas de compatibilidad

| ID | Caso de prueba | Pasos | Resultado esperado | Prioridad |
|---|---|---|---|---|
| CP-COMP-01 | Ejecución en Android | Ejecutar `flutter run` en emulador/dispositivo Android | Funcionalidad completa sin errores visuales | Alta |
| CP-COMP-02 | Ejecución en iOS | Ejecutar en simulador iOS | Funcionalidad completa sin errores visuales | Alta |
| CP-COMP-03 | Ejecución en Web | Ejecutar `flutter run -d chrome` | Funcionalidad principal disponible (con las limitaciones propias de la plataforma web) | Media |
| CP-COMP-04 | Distintos tamaños de pantalla | Probar en tablet y teléfono | El diseño se adapta (responsive) sin elementos cortados | Media |

---

## 5. Evidencias simuladas de resultados

> Estas evidencias son **simuladas** para efectos de la entrega académica, representando el formato en el que el equipo debe registrar resultados reales de ejecución.

### 5.1 Resumen de ejecución (Sprint de pruebas #1)

| Métrica | Valor |
|---|---|
| Total de casos planificados | 20 |
| Casos ejecutados | 20 |
| Casos aprobados (PASS) | 17 |
| Casos fallidos (FAIL) | 2 |
| Casos bloqueados | 1 |
| % de éxito | 85 % |

### 5.2 Detalle de ejecución

| ID | Resultado | Evidencia | Observación |
|---|---|---|---|
| CP-CFG-01 | ✅ PASS | Captura: app inicia y muestra listado en 1.8 s | — |
| CP-CFG-02 | ✅ PASS | Captura: mensaje "Configuración no encontrada" | — |
| CP-CFG-03 | ⚠️ FAIL | Log: excepción `401 Unauthorized` mostrada sin traducir al usuario | **Defecto DEF-001** registrado en GitHub Issues |
| CP-LIST-01 | ✅ PASS | Captura: 20 películas populares cargadas | — |
| CP-LIST-02 | ✅ PASS | Video: scroll carga página 2 y 3 correctamente | — |
| CP-LIST-04 | ⚠️ FAIL | Captura: pantalla en blanco sin mensaje de error | **Defecto DEF-002** registrado en GitHub Issues |
| CP-SRCH-01 | ✅ PASS | Captura: búsqueda "Avatar" retorna 5 resultados | — |
| CP-SRCH-02 | ✅ PASS | Captura: estado vacío mostrado correctamente | — |
| CP-DET-01 | ✅ PASS | Captura: detalle con sinopsis y rating | — |
| CP-FAV-01 | ⛔ BLOQUEADO | No se pudo verificar: módulo de favoritos aún en desarrollo | Pendiente para el siguiente sprint |
| Resto de casos (11) | ✅ PASS | Registrados en la hoja de seguimiento del equipo | — |

### 5.3 Registro de defectos (bitácora simulada)

| ID Defecto | Caso relacionado | Severidad | Descripción | Estado |
|---|---|---|---|---|
| DEF-001 | CP-CFG-03 | Media | El error 401 de la API se muestra técnico, no amigable para el usuario | Abierto |
| DEF-002 | CP-LIST-04 | Alta | Sin conexión, la pantalla queda en blanco en vez de mostrar mensaje de error | Abierto |

### 5.4 Gráfico de resultados (representación textual)

```
PASS       ████████████████████████████████████████████████ 85% (17)
FAIL       ██████ 10% (2)
BLOQUEADO  ███ 5% (1)
```

---

## 6. Conclusiones del plan de pruebas

- El sistema cubre correctamente los flujos principales (listado, búsqueda, detalle).
- Se identificaron 2 defectos que deben resolverse antes del release: manejo de errores de red y mensajes de error de autenticación con la API.
- El módulo de favoritos requiere completarse y probarse en el siguiente ciclo.
- Se recomienda automatizar los casos de prioridad Alta como parte de un pipeline de integración continua (GitHub Actions) para evitar regresiones futuras.
