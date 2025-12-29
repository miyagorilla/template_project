# --- Stage 1: dev (開発環境) ---
FROM mcr.microsoft.com/devcontainers/base:debian AS dev
RUN apt-get update && apt-get install -y build-essential cmake gdb

# --- Stage 2: builder (ビルド作業用) ---
FROM dev AS builder
COPY . /src
RUN cd /src && cmake -B build && cmake --build build

# --- Stage 3: runtime (実行環境) ---
FROM debian:bookworm-slim AS runtime
COPY --from=builder /src/build/my_app /usr/local/bin/my_app
CMD ["my_app"]