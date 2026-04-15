FROM node:20-alpine

WORKDIR /app

COPY package*.json ./

RUN npm ci --production=false

COPY . .

RUN npm run build || echo "No build script"

EXPOSE 3000

CMD ["npm", "start"]
