FROM node:18-alpine AS build
WORKDIR /app

COPY package*.json ./
COPY client/package*.json ./client/
RUN npm install
RUN npm install --prefix client

COPY . .
RUN npm run build --prefix client

FROM node:18-alpine AS production
WORKDIR /app
ENV NODE_ENV=production

COPY package*.json ./
COPY client/package*.json ./client/
RUN npm install --omit=dev
RUN npm install --prefix client --omit=dev

COPY . .
COPY --from=build /app/client/build ./client/build

EXPOSE 5000
CMD ["node", "server.js"]

