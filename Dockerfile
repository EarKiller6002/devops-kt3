FROM mirror.gcr.io/library/node:20-alpine

WORKDIR /app

COPY package*.json ./
RUN npm config set registry https://npmmirror.com && \
    npm ci --only=production

COPY src ./src

EXPOSE 3000

CMD ["npm", "start"]
