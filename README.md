# React Docker Demo

Aplicación mínima de una sola página construida con React y Vite. La aplicación muestra un elemento `<h1>` y se ejecuta en producción dentro de un contenedor Docker servido por Nginx.

## Objetivo de la práctica

Compilar una aplicación React + Vite mediante una imagen Node.js 22 Alpine y servir los archivos estáticos generados usando Nginx Alpine dentro de Docker.

## Tecnologías utilizadas

- React
- Vite
- Docker
- Node.js 22 Alpine
- Nginx Alpine

## Requisitos previos

- Docker Desktop instalado.
- Docker Desktop en ejecución.

## Estructura general del proyecto

```text
.
+-- src/
|   +-- main.jsx
|   +-- style.css
+-- index.html
+-- package.json
+-- package-lock.json
+-- vite.config.js
+-- Dockerfile
+-- .dockerignore
+-- README.md
```

## Construir la imagen

Desde la raíz del proyecto, ejecutar:

```bash
docker build -t react-vite-docker-minimal .
```

## Ejecutar el contenedor

```bash
docker run --rm -p 8080:80 --name react-vite-docker-minimal react-vite-docker-minimal
```

> **Nota:** Se utiliza la opción `--rm` para que Docker elimine automáticamente el contenedor cuando este finalice. Es una práctica útil para pruebas y ejecuciones temporales.

## URL de acceso

Abrir en el navegador:

```text
http://localhost:8080
```

## Comandos opcionales

Ver contenedores activos:

```bash
docker ps
```

Detener el contenedor:

```bash
docker stop react-vite-docker-minimal
```

Eliminar la imagen:

```bash
docker rmi react-vite-docker-minimal
```

## Dockerfile multi-stage

El `Dockerfile` utiliza dos etapas:

- **Etapa de compilación:** usa `node:22-alpine`, instala dependencias con `npm ci` y genera la versión de producción con `npm run build`.
- **Etapa final:** usa `nginx:alpine` y copia el contenido de `dist` hacia `/usr/share/nginx/html` para servir la aplicación en el puerto `80`.


## Autor

Luis Pereira.
