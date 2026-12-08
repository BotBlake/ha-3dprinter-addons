ARG BUILD_FROM="ghcr.io/home-assistant/base:3.24"

FROM ${BUILD_FROM} AS final

ENV LANG C.UTF-8

RUN echo "Install base requirements." \
    && apk add --no-cache --virtual .necessary-mjpeg-streamer libjpeg nginx libgphoto2 \
    && echo "Install mjpg-streamer." \
    && apk add --no-cache --virtual .build-dependencies-mjpgstreamer make cmake build-base linux-headers libjpeg-turbo-dev libgphoto2-dev \
    && wget -O /tmp/mjpg-streamer.tar.gz https://github.com/jacksonliam/mjpg-streamer/archive/310b29f4a94c46652b20c4b7b6e5cf24e532af39.tar.gz \
    && mkdir /tmp/mjpg-streamer \
    && tar xzf /tmp/mjpg-streamer.tar.gz -C /tmp/mjpg-streamer --strip-components=1 \
    && cd /tmp/mjpg-streamer/mjpg-streamer-experimental/ \
    && cmake -S . -B _build -DCMAKE_BUILD_TYPE=Release -DCMAKE_POLICY_VERSION_MINIMUM=3.5 \
    && make --silent \
    && make install --silent \
    && mv www/ /www_mjpg \
    && rm -rf /tmp/mjpg-streamer /tmp/mjpg-streamer.tar.gz \
    && apk del --no-cache .build-dependencies-mjpgstreamer
COPY rootfs/ /
WORKDIR /

# Make files executable
RUN chmod +x /etc/cont-init.d/*.sh
RUN chmod +x /etc/services.d/*/*
