FROM node:latest

WORKDIR /app

COPY . .

RUN npm install --omit=dev

ENV SECRET_KEY=s3cr3t_k3y_abc123

ENV DB_PASSWORD=admin123

RUN apt-get update && apt-get install -y curl vim wget

EXPOSE 3000

EXPOSE 22

CMD ["node", "server.js"]
