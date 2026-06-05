FROM node:18-alpine

WORKDIR /app

COPY package*.json ./

RUN npm install --production

COPY . .

EXPOSE 3000

CMD ["npm", "start"]

#COMANDOS PARA RODDAR LOCALMENTE
#docker build -t educaoproject .
#docker run -p educaoproject | PARA RODAR APENAS DURANTE O CMD ABERTO
#docker run -d -p educaoproject | PARA RODAR EM SEGUNDO PLANO

#COMANDOS PARA VER OS CONTAINER
#docker ps | PARA CONTAINER QUE ESTÃO RODANDO
#docker ps -a | PARA VER TODOS
#docker stop ID DO CONTAINER  