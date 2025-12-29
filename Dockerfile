# --- Stage 1: dev ---
FROM mcr.microsoft.com/devcontainers/base:debian AS dev

# コンパイラはこっちに入れる
RUN apt-get update && apt-get install -y \
    gcc-aarch64-linux-gnu \
    g++-aarch64-linux-gnu \
    qemu-user-static \  
    && rm -rf /var/lib/apt/lists/*

# --- Stage 2: builder (ビルド作業用) ---
FROM dev AS builder
COPY . /src
RUN cd /src && cmake -B build && cmake --build build

# --- Stage 3: runtime (実行環境) ---
FROM debian:bookworm-slim AS runtime
COPY --from=builder /src/build/my_app /usr/local/bin/my_app
CMD ["my_app"]
