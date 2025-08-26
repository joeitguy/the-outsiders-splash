# Dockerfile.backend
FROM image-dev-base
WORKDIR /app/backend
COPY backend/ /app/backend
RUN pip install -r requirements.txt
CMD ["flask", "run", "--host=0.0.0.0"]

WORKDIR /app
COPY . . 

FROM node:18

WORKDIR /app

COPY package.json ./
COPY package-lock.json ./
RUN npm install

COPY . .

EXPOSE 3000
CMD ["npm", "start"]

