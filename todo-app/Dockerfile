# Build Stage
FROM node:current-alpine AS builder

RUN apk add --no-cache python3 g++ make

WORKDIR /app

COPY package.json yarn.lock ./

RUN yarn install

COPY . .

# Runtime Stage
FROM node:current-alpine

WORKDIR /app

COPY --from=builder /app/package.json ./
COPY --from=builder /app/yarn.lock ./
COPY --from=builder /app/src ./src

RUN yarn install --production

EXPOSE 3000

CMD [ "node", "src/index.js" ]