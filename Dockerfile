# =========================
# ETAPA 1: BUILD
# =========================

FROM node:22-alpine AS nodebuilder

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .

RUN npm run build


# =========================
# ETAPA 2: PRODUCCIÓN
# =========================

FROM node:22-alpine AS runner

WORKDIR /app

ENV NODE_ENV=production

# 0. Parcheamos paquetes del sistema operativo (reduce hallazgos de Trivy)
RUN apk update && apk upgrade --no-cache

# 1. Copiamos los archivos asignando la propiedad al usuario 'node'
# El flag --chown=node:node asigna la propiedad durante la copia sin crear capas extra
COPY --chown=node:node package*.json ./

# 2. Instalación limpia de dependencias de producción
RUN npm ci --omit=dev

# 3. Copiamos los artefactos compilados asignando la propiedad al usuario 'node'
COPY --chown=node:node --from=nodebuilder /app/.next ./.next
COPY --chown=node:node --from=nodebuilder /app/public ./public
COPY --chown=node:node --from=nodebuilder /app/next.config.* ./

# Hacemos que todo el directorio /app sea de SOLO LECTURA (555 o 444)
RUN chmod -R 555 /app
# Si la app necesitara escribir en alguna carpeta específica (ej. /app/tmp o /app/cache):
# RUN chmod -R 755 /app/tmp

# 4. CAMBIO DE SEGURIDAD: Dejamos de ser 'root' y pasamos al usuario sin privilegios 'node'
USER node

EXPOSE 3000

CMD ["npm", "start"]