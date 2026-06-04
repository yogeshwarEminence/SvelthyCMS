# =====================================
# Stage 1 - Build
# =====================================
FROM oven/bun:1 AS builder

WORKDIR /app

COPY package.json bun.lock* ./

RUN bun install

COPY . .

RUN bun run build

# =====================================
# Stage 2 - Runtime
# =====================================
FROM node:24-slim

WORKDIR /app

COPY --from=builder /app .

EXPOSE 4173

CMD ["bun", "run", "preview", "--host", "0.0.0.0"]