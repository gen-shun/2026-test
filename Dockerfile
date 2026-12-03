FROM node:22-alpine
RUN apk upgrade --no-cache
WORKDIR /app
COPY package*.json ./
RUN npm install -g npm@latest
COPY . .
CMD ["npm", "start"]
