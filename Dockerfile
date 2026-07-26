# Etapa 1: compila la aplicacion React + Vite con Node.js.
FROM node:22-alpine AS build

WORKDIR /app

# Copia primero los manifiestos para aprovechar la cache de Docker.
COPY package*.json ./
RUN npm ci

# Copia el codigo fuente y genera los archivos estaticos de produccion.
COPY . .
RUN npm run build

# Etapa 2: sirve la aplicacion compilada con Nginx.
FROM nginx:alpine

COPY --from=build /app/dist /usr/share/nginx/html

# Nginx escucha en el puerto 80 dentro del contenedor.
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
