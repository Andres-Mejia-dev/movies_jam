# Gestión Post-Proyecto — Movies Jam

**Repositorio:** https://github.com/Andres-Mejia-dev/movies_jam

## 1. Objetivo

Definir cómo el equipo dará seguimiento, soporte y mantenimiento a Movies Jam una vez entregada la versión inicial, asegurando su calidad y vigencia en el tiempo.

## 2. Niveles de soporte

| Nivel | Descripción | Tiempo de respuesta objetivo | Canal |
|---|---|---|---|
| **Nivel 1 — Soporte básico** | Dudas de uso, preguntas frecuentes, errores de configuración del `.env` | 24–48 h | GitHub Issues (etiqueta `soporte`) |
| **Nivel 2 — Corrección de errores (bugs)** | Fallos funcionales reportados por usuarios o detectados en pruebas de regresión | 3–5 días hábiles según severidad | GitHub Issues (etiqueta `bug`) + Pull Request de corrección |
| **Nivel 3 — Mejora evolutiva** | Nuevas funcionalidades o cambios significativos | Planificado por sprint/iteración | GitHub Issues (etiqueta `enhancement`) + backlog del proyecto |

## 3. Clasificación de severidad para incidentes

| Severidad | Ejemplo | SLA de atención |
|---|---|---|
| **Crítica** | La app no inicia o no carga ningún dato en ninguna plataforma | 24 horas |
| **Alta** | Una funcionalidad principal falla (búsqueda, detalle) en una plataforma | 3 días hábiles |
| **Media** | Error visual o de UX que no bloquea el uso | 1 semana |
| **Baja** | Mejora cosmética o sugerencia | Se agenda en el backlog |

## 4. Estrategia de versionado y mantenimiento del código

- **Versionado semántico** (`MAJOR.MINOR.PATCH`) para cada release publicado en `pubspec.yaml` y en los *tags* de GitHub.
- Uso de ramas: `main` (estable), `develop` (integración), `feature/*` (nuevas funciones), `fix/*` (correcciones).
- Toda corrección o mejora se integra mediante **Pull Request**, con al menos una revisión (`code review`) de otro integrante del equipo antes de fusionar.
- Actualización periódica de dependencias (`pubspec.yaml`) para mitigar vulnerabilidades y mantener compatibilidad con versiones recientes del SDK de Flutter.

## 5. Monitoreo y seguimiento post-entrega

| Actividad | Frecuencia | Responsable |
|---|---|---|
| Revisión de Issues abiertos en GitHub | Semanal | Líder técnico del equipo |
| Verificación de vigencia de la API key / cambios en la API de TMDB | Mensual | Desarrollador backend/integraciones |
| Ejecución de pruebas de regresión (smoke tests) | Antes de cada release | QA |
| Recolección de retroalimentación de usuarios | Continua (a través de Issues o encuestas informales) | Product Owner |
| Revisión de dependencias desactualizadas o vulnerables | Mensual | Cualquier integrante asignado en rotación |

## 6. Plan de comunicación con los usuarios/stakeholders

- **Notas de versión (Release Notes):** cada nueva versión publicada en GitHub incluirá un resumen de cambios, correcciones y mejoras.
- **Canal de reporte único:** todas las incidencias se centralizan en la pestaña *Issues* del repositorio para mantener trazabilidad histórica.
- **Reuniones de seguimiento del equipo:** sesiones periódicas breves para revisar el estado del backlog de soporte y priorizar próximos ajustes.

## 7. Criterios de fin de vida (End of Life) o migración

- Si TheMovieDB modifica sustancialmente su API (cambios de autenticación, endpoints o límites de uso), se evaluará una migración planificada, documentando el impacto antes de intervenir el código en producción.
- Si el proyecto deja de mantenerse activamente, se documentará el estado final en el `README.md` y se archivará el repositorio indicando claramente su condición, para no generar expectativas de soporte futuro.

## 8. Resumen del ciclo de vida cubierto

```
Planeación → Desarrollo → Pruebas → Entrega → Soporte y Mantenimiento → Evolución / Fin de vida
                                          ↑___________________________|
                                       (retroalimentación continua)
```

Esta estrategia cierra el ciclo de vida del software documentado en este repositorio, garantizando que Movies Jam no solo se entrega funcional, sino que cuenta con un proceso claro para sostener su calidad en el tiempo.
