# Stage 1: Build the backend
FROM ubuntu:latest as backend
WORKDIR /home/rust/src
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    build-essential \
    curl \
    libssl-dev \
    pkg-config \
    protobuf-compiler \
    && rm -rf /var/lib/apt/lists/*
RUN curl https://sh.rustup.rs -sSf | sh -s -- -y
ENV PATH="/root/.cargo/bin:${PATH}"
RUN rustup component add rustfmt
COPY . .
RUN cargo build --release --bin sshx-server && \
    cp target/release/sshx-server /usr/local/bin

# Stage 2: Build the frontend
FROM node:lts as frontend
WORKDIR /usr/src/app
COPY . .
RUN npm ci
RUN npm run build

# Stage 3: Final image
FROM ubuntu:latest
WORKDIR /root
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    tar \
    && rm -rf /var/lib/apt/lists/*
COPY --from=frontend /usr/src/app/build build
COPY --from=backend /usr/local/bin/sshx-server .
CMD ["./sshx-server", "--listen", "::"]
