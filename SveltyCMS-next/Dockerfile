FROM oven/bun:1

RUN apt-get update && apt-get install -y \
    python3 \
    python3-setuptools \
    make \
    g++ \
    git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY package.json bun.lock ./

RUN bun install --ignore-scripts

COPY . .

EXPOSE 4173

CMD ["bun", "run", "preview", "--host", "0.0.0.0"]