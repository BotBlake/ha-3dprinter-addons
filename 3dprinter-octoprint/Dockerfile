ARG BUILD_FROM="ghcr.io/home-assistant/base-debian:trixie"
FROM ${BUILD_FROM}
ARG OCTOPRINT_VERSION="2.0.3"

COPY --from=ghcr.io/astral-sh/uv:0.13.13 /uv /usr/local/bin/uv

LABEL org.opencontainers.image.title="Home Assistant Add-on: 3DPrinter-OctoPrint" \
      org.opencontainers.image.description="3DPrinter-OctoPrint addon for Home-Assistant." \
      org.opencontainers.image.source="https://github.com/botblake/ha-3dprinter-addons"

# Setup path for persistent install of Python packages
ENV PYTHONPATH=/data/python/octoprint
ENV PYTHONUSERBASE=/data/python/octoprint
ENV PATH=/data/python/octoprint/bin:${PATH}
ENV OCTOPRINT_VERSION=${OCTOPRINT_VERSION}
ENV UV_LINK_MODE=copy

# Install dependencies
RUN apt update \
    && apt install -y \
        --no-install-recommends \
        python3-dev \
        build-essential \
        caddy \
        libffi-dev \
        # Extras.
        ffmpeg \
        avrdude \
        dfu-util \
        dfu-programmer \
        stm32flash \
        # Development/testing
        vim \
    && \
    apt clean

# Copy root filesystem
COPY rootfs /
RUN chmod +x /etc/cont-init.d/*.sh
RUN chmod +x /etc/services.d/*/*
RUN chmod +x /scripts/*.sh

# Test install, verify that install will be possible.
RUN sed 's/#!/# #!/' /etc/cont-init.d/octoprint.sh > /tmp/octoprint.sh 
RUN bash /tmp/octoprint.sh \
    && rm -rf /data/* /tmp/*
