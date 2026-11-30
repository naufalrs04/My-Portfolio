FROM node:22.14.0 AS builder
WORKDIR /myapp
COPY package*.json .
RUN npm ci
COPY . .
RUN npm run build
EXPOSE 3000

RUN npm run build
FROM node:22.14.0 AS runner
WORKDIR /myapp

COPY --from=builder /myapp/package*.json ./
COPY --from=builder /myapp/node_modules ./node_modules
COPY --from=builder /myapp/.next ./.next
COPY --from=builder /myapp/public ./public
EXPOSE 3000
CMD ["npm", "run", "start"]
