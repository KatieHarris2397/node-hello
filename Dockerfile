FROM mirror.gcr.io/library/node:22-alpine

WORKDIR /app

COPY package*.json ./

# Use npm ci if lockfile exists, else npm install
RUN npm ci

COPY . .

# The app is a simple Node script (index.js), no build step required

ENV NODE_ENV=production
ENV PORT=8080
ENV HOSTNAME=0.0.0.0

EXPOSE 8080

CMD ["npm", "start"]