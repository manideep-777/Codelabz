FROM node:18-alpine AS development

WORKDIR /app

COPY package.json package-lock.json ./
# --legacy-peer-deps: required due to MUI v5 peer dependency conflicts
RUN npm install --legacy-peer-deps

COPY . .

EXPOSE 5173
# --host 0.0.0.0: required for Docker port forwarding to host
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]

# --- production stage: build then serve with nginx ---
FROM node:18-alpine AS builder

WORKDIR /app
COPY package.json package-lock.json ./
RUN npm install --legacy-peer-deps
COPY . .
RUN npm run build

FROM nginx:alpine AS production
COPY --from=builder /app/dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
