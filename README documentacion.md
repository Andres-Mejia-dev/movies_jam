# Documentación de Ciclo de Vida — Movies Jam

Esta carpeta contiene la entrega de documentación técnica y gestión del ciclo de vida del software para el proyecto **Movies Jam** (https://github.com/Andres-Mejia-dev/movies_jam(ing.software)), continuando el trabajo previo del equipo sobre el problema seleccionado.

## Contenido

| Archivo | Contenido |
|---|---|
| [`01_plan_pruebas.md`](./01_plan_pruebas.md) | Plan de pruebas: casos de prueba, estrategia (unitarias, integración, UI, estrés, regresión, compatibilidad) y evidencias simuladas de ejecución |
| [`02_manual_usuario.md`](./02_manual_usuario.md) | Manual básico de usuario: instalación, uso de la app, mensajes del sistema y FAQ |
| [`03_documentacion_tecnica.md`](./03_documentacion_tecnica.md) | Documentación técnica: arquitectura, tecnologías utilizadas y su justificación, estructura del repositorio |
| [`04_gestion_post_proyecto.md`](./04_gestion_post_proyecto.md) | Gestión post-proyecto: niveles de soporte, SLA, versionado, monitoreo y plan de comunicación |

## Cómo usar esta entrega

1. Copiar esta carpeta `docs/` a la raíz del repositorio `movies_jam` (o a la carpeta de documentación que el equipo prefiera).
2. Hacer commit y push a una rama (por ejemplo `docs/entrega-ciclo-de-vida`) y abrir un Pull Request hacia `main` para dejar trazabilidad en GitHub.
3. Ajustar los apartados marcados como **[verificar con el equipo]** en el plan de pruebas según la implementación real del código en `lib/`, ya que algunos detalles (por ejemplo, si el módulo de favoritos ya está implementado) no eran visibles públicamente al momento de elaborar este documento.
4. Registrar los defectos reales encontrados como *Issues* de GitHub, replicando el formato de la bitácora de ejemplo incluida en el plan de pruebas.

## Nota metodológica

Toda la documentación se basó en la información pública disponible del repositorio (README, `.env.template`, estructura estándar de un proyecto Flutter) más el conocimiento general de buenas prácticas de ingeniería de software. Se recomienda que el equipo la revise y complemente con los detalles internos del código (nombres reales de pantallas, servicios, y estado de cada módulo) para que quede perfectamente alineada con la implementación actual antes de la entrega final.
