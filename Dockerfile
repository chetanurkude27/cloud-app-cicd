FROM node:18-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm install 
COPY . .
RUN npm run build

FROM nginx: alpine
RUN run /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY -- from =build /app/list/usr/share/nginx/html
EXPOSE 80
CMD ["nginx","-g","deamon off;"]
