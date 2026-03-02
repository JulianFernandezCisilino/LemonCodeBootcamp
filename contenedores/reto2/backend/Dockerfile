FROM node:25-alpine

WORKDIR /app

COPY package.json package-lock.json ./

#Instalacion de dependencias recomendada en: https://docs.docker.com/guides/nodejs/containerize/
RUN npm ci --omit=dev --no-audit --no-fund
RUN npm cache clean --force

COPY . .

EXPOSE 5000

CMD ["npm", "start"]
