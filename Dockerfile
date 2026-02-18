# NISFLIX NEWSLETTER - Dockerfile
# Multi-stage build para optimizar tamaño de imagen

# ============================================
# STAGE 1: Build
# ============================================
FROM node:20-alpine AS builder

WORKDIR /app

# Instalar dependencias necesarias para build
RUN apk add --no-cache git

# Copiar archivos de configuración
COPY package*.json ./
COPY astro.config.mjs ./
COPY tsconfig.json ./
COPY src/content.config.ts ./

# Instalar dependencias
RUN npm ci --only=production

# Copiar código fuente
COPY src/ ./src/
COPY public/ ./public/

# Build de la aplicación
RUN npm run build

# ============================================
# STAGE 2: Production (Nginx)
# ============================================
FROM nginx:alpine-slim

# Instalar curl para healthchecks
RUN apk add --no-cache curl

# Eliminar configuración por defecto
RUN rm -rf /etc/nginx/conf.d/* /usr/share/nginx/html/*

# Copiar configuración personalizada de nginx
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copiar archivos estáticos generados
COPY --from=builder /app/dist /usr/share/nginx/html

# Crear directorio para imágenes (si no existe en el build)
RUN mkdir -p /usr/share/nginx/html/images

# Configurar permisos
RUN chown -R nginx:nginx /usr/share/nginx/html && \
    chmod -R 755 /usr/share/nginx/html

# Healthcheck
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:8080/ || exit 1

# Exponer puerto
EXPOSE 8080

# Usar usuario no-root
USER nginx

# Iniciar nginx
CMD ["nginx", "-g", "daemon off;"]
