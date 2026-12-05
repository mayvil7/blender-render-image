# Headless Blender 4.5 LTS for GPU (Cycles OptiX/CUDA) rendering on rented machines.
FROM nvidia/cuda:12.4.1-base-ubuntu22.04
LABEL org.opencontainers.image.source=https://github.com/mayvil7/blender-render-image
ENV DEBIAN_FRONTEND=noninteractive NVIDIA_DRIVER_CAPABILITIES=all
RUN apt-get update && apt-get install -y --no-install-recommends \
      libxi6 libxxf86vm1 libxfixes3 libxrender1 libgl1 libxkbcommon0 libsm6 libice6 libegl1 \
      xz-utils curl ca-certificates openssh-client rsync tar && rm -rf /var/lib/apt/lists/*
RUN curl -sL https://download.blender.org/release/Blender4.5/blender-4.5.17-linux-x64.tar.xz -o /tmp/b.tar.xz \
 && mkdir -p /opt/blender && tar -xJf /tmp/b.tar.xz -C /opt/blender --strip-components=1 && rm /tmp/b.tar.xz \
 && ln -s /opt/blender/blender /usr/local/bin/blender && blender -b --version
