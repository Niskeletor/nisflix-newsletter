# Nisflix Newsletter

Newsletter web interna para la plataforma Nisflix (Jellyfin). Desarrollada con Astro y Docker.

## 🚀 Quick Start

```bash
# Instalar dependencias
npm install

# Desarrollo local
npm run dev

# Build para producción
npm run build

# Docker
docker-compose up -d
```

## 📁 Estructura

```
├── src/
│   ├── components/     # Componentes Astro
│   ├── layouts/        # Layouts de página
│   ├── pages/          # Rutas
│   ├── content/        # Newsletters en Markdown
│   └── styles/         # CSS del tema
├── public/             # Assets estáticos
└── docker-compose.yml  # Orquestación
```

## 📝 Añadir Newsletter

Crear archivo en `src/content/newsletters/`:

```markdown
---
title: "Título"
description: "Descripción"
publishDate: 2026-02-20
author: "Nisflix Team"
featured: true
tags: ["general"]
---

Contenido en Markdown...
```

## 🔧 Tecnologías

- [Astro](https://astro.build/) - Framework web
- TypeScript - Tipado
- Docker - Contenerización
- Nginx - Servidor web

## 🎭 Sección de Suscripción Paródica

La página de inicio incluye una sección de suscripción de **coña/parodia** con temática sci-fi sarcástica (`SubscriptionParody.astro`). Contiene dos planes ficticios:

- **Stoic Tolerance**: Plan irónico con "beneficios" estoicos
- **Woke Snob Premium**: Plan satírico sobre cultura "woke"

> ⚠️ **Aviso**: Esta sección es puramente satírica y no tiene funcionalidad de pago real. Los botones muestran mensajes humorísticos aleatorios. Se incluye como elemento de humor interno de la comunidad Nisflix.

## 📄 Licencia

Privado - Uso interno Nisflix
