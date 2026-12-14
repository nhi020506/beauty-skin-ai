# image frontend: build bang Node, phuc vu file tinh bang Nginx

# ---- buoc 1: build ----
FROM node:22-alpine AS build
WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .
# dia chi API duoc "dong cung" vao luc build (Vite doc bien VITE_ luc build)
ARG VITE_API_URL=http://localhost:5050/api
ENV VITE_API_URL=$VITE_API_URL
RUN npm run build

# ---- buoc 2: phuc vu ----
FROM nginx:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
