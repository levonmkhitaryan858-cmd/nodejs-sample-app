FROM node:22-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY app.js ./
ENV PORT=5000
CMD ["node", "-e", "require('./app.js').listen()"]