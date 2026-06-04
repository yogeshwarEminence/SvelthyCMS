# =========================
# Build Stage
# =========================
FROM oven/bun:1 AS builder

# Install native build tools
RUN apt-get update && apt-get install -y \
    python3 \
    make \
    g++ \
    git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY package.json bun.lock* ./

RUN bun install

COPY . .

RUN bun run build

# =========================
# Runtime Stage
# =========================
FROM oven/bun:1

WORKDIR /app

COPY --from=builder /app .

EXPOSE 4173

CMD ["bun", "run", "preview", "--host", "0.0.0.0"]