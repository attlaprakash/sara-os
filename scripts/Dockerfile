FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    bc \
    build-essential \
    bzip2 \
    ca-certificates \
    cpio \
    curl \
    file \
    g++ \
    gcc \
    git \
    gzip \
    libncurses-dev \
    libssl-dev \
    libelf-dev \
    make \
    patch \
    perl \
    python3 \
    python3-pip \
    rsync \
    sed \
    tar \
    unzip \
    wget \
    which \
    xz-utils \
    xorriso \
    dosfstools \
    mtools \
    zstd \
    && rm -rf /var/lib/apt/lists/*

# Buildroot refuses to run as root unless FORCE_UNSAFE_CONFIGURE=1 is set;
# use a dedicated unprivileged builder user for clean builds.
RUN useradd -m -s /bin/bash builder
USER builder
WORKDIR /workspace
