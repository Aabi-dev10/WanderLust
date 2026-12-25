FROM node:20-alpine

RUN mkdir -p /wanderlust/doclust

COPY package*.json /wanderlust/doclust/
RUN npm install --prefix /wanderlust/doclust

COPY . /wanderlust/doclust

CMD ["node", "/wanderlust/doclust/app.js"]