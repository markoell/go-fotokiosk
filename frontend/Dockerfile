FROM node:20-alpine

WORKDIR /app
COPY package*.json ./
RUN npm install

COPY . .

EXPOSE 80
# Use host 0.0.0.0 and port 80 to match docker-compose
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0", "--port", "80"]
