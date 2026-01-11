FROM node:20-alpine

RUN apk add --no-cache ffmpeg

WORKDIR /app
COPY server.js .

RUN npm install express multer

EXPOSE 3000
CMD ["node", "server.js"]
