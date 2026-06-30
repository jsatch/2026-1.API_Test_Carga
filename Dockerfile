FROM node:20-alpine

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY prisma ./prisma/
COPY tsconfig.json ./
COPY prisma.config.ts ./
COPY src ./src/

RUN DATABASE_URL=file:/tmp/dummy.db npx prisma generate
RUN npm run build
RUN cp -r src/generated dist/generated

EXPOSE 5002

CMD ["sh", "-c", "npx prisma migrate deploy && node dist/index.js"]
