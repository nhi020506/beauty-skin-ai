# image chay backend (Node.js + Express)
FROM node:22-alpine

WORKDIR /app

# cai thu vien truoc (tan dung cache khi chi sua code)
COPY package*.json ./
RUN npm ci --omit=dev

# chep code vao image (.dockerignore da loai node_modules, .env, uploads)
COPY . .

EXPOSE 5050
CMD ["node", "server.js"]
