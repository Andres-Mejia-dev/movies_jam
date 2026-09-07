# Manual de Usuario — Movies Jam

**Versión:** 1.0 · **Repositorio:** https://github.com/Andres-Mejia-dev/movies_jam

## 1. ¿Qué es Movies Jam?

Movies Jam es una aplicación móvil (y multiplataforma) desarrollada en Flutter que permite explorar información de películas — populares, mejor calificadas y próximos estrenos — utilizando el catálogo público de **TheMovieDB (TMDB)**. Permite buscar títulos y consultar el detalle de cada película (sinopsis, fecha de estreno, calificación, género, entre otros datos).

## 2. Requisitos previos

| Requisito | Detalle |
|---|---|
| Dispositivo | Smartphone Android o iOS, o computador con navegador (versión web) |
| Conexión a internet | Necesaria para consultar el catálogo de TMDB |
| Cuenta de TheMovieDB | Solo necesaria para quien instala/compila la app (obtener una API key gratuita en https://www.themoviedb.org/) |

## 3. Instalación y configuración inicial (para quien despliega la app)

1. Clonar o descargar el repositorio del proyecto.
2. Copiar el archivo `.env.template` y renombrar la copia a `.env`.
3. Abrir el archivo `.env` y completar la variable con la API key personal de TheMovieDB.
4. Instalar las dependencias del proyecto (`flutter pub get`).
5. Ejecutar la aplicación en el dispositivo o emulador deseado (`flutter run`).

> Si no se configura correctamente el archivo `.env`, la aplicación no podrá mostrar información de películas, ya que depende del servicio externo de TMDB.

## 4. Primeros pasos como usuario final

### 4.1 Pantalla principal
Al abrir la aplicación, el usuario ve un listado de películas organizado por categorías (por ejemplo: **Populares**, **Mejor calificadas**, **Próximos estrenos**). Cada elemento muestra el póster, el título y la calificación promedio.

### 4.2 Explorar el catálogo
- Desplácese verticalmente para ver más títulos; la lista carga resultados adicionales automáticamente a medida que se acerca al final (scroll infinito).
- Cambie entre categorías tocando las pestañas o el filtro disponible en la parte superior.

### 4.3 Buscar una película
1. Toque el ícono de búsqueda (lupa).
2. Escriba el nombre total o parcial de la película.
3. Los resultados se actualizan mostrando las coincidencias encontradas en TMDB.
4. Si no hay coincidencias, se mostrará un mensaje indicando que no se encontraron resultados.

### 4.4 Ver el detalle de una película
1. Toque cualquier póster o tarjeta del listado o de los resultados de búsqueda.
2. Se abrirá una pantalla con:
   - Póster en tamaño ampliado.
   - Título original y/o traducido.
   - Sinopsis.
   - Fecha de estreno.
   - Calificación promedio de los usuarios de TMDB.
   - Género(s).
3. Use el botón de retroceso (flecha o gesto de deslizar) para volver al listado anterior.

### 4.5 Favoritos (si la funcionalidad está habilitada en su versión)
1. Desde el detalle de una película, toque el ícono de favorito (corazón o estrella).
2. La película quedará guardada en su lista personal de favoritos.
3. Para quitarla, vuelva a tocar el mismo ícono.

## 5. Mensajes y estados que puede encontrar

| Situación | Qué significa | Qué hacer |
|---|---|---|
| Pantalla con ícono de "sin conexión" | No hay acceso a internet | Verifique su conexión Wi-Fi/datos y vuelva a intentar |
| "No se encontraron resultados" | La búsqueda no coincide con ningún título en TMDB | Intente con otro término o revise la ortografía |
| Rueda de carga prolongada | La API de TMDB está respondiendo lento | Espere unos segundos; si persiste, reinicie la app |
| Mensaje de error de configuración | La API key no es válida o falta | Contacte al equipo de soporte técnico (ver sección 7) |

## 6. Preguntas frecuentes (FAQ)

**¿La aplicación funciona sin internet?**
No. Movies Jam consulta la información en tiempo real desde TheMovieDB, por lo que requiere conexión activa.

**¿Puedo usar la app en varias plataformas?**
Sí, el proyecto está preparado para Android, iOS, Web, Windows, macOS y Linux, aunque la experiencia puede variar levemente según la plataforma.

**¿Los datos de las películas son oficiales?**
Sí, provienen directamente del catálogo público de TheMovieDB (TMDB), una base de datos colaborativa ampliamente utilizada en la industria.

**¿Qué hago si la app se cierra inesperadamente?**
Vuelva a abrirla; si el problema persiste, repórtelo siguiendo el procedimiento de soporte de la sección 7.

## 7. Soporte

Para reportar errores o solicitar ayuda, diríjase a la sección de **Issues** del repositorio oficial:
https://github.com/Andres-Mejia-dev/movies_jam/issues

Al reportar un problema, incluya:
- Plataforma utilizada (Android/iOS/Web/otra).
- Pasos para reproducir el problema.
- Captura de pantalla si es posible.
