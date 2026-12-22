FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

LABEL org.opencontainers.image.title="bash" \
      org.opencontainers.image.description="Bash with GNU awk, sed, grep, coreutils and bc on Alpine in a non-root image" \
      org.opencontainers.image.vendor="Think-Cube" \
      org.opencontainers.image.authors="contact@thinkcube.dev" \
      org.opencontainers.image.licenses="MIT"

ENV LANG=C.UTF-8

# The upgrade is what lets the weekly rebuild pick up security patches
# while the base image stays pinned by digest.
RUN apk upgrade --no-cache && \
    apk add --no-cache \
        bash \
        bc \
        coreutils \
        gawk \
        grep \
        sed

RUN addgroup -S -g 10001 app && \
    adduser -S -D -u 10001 -G app -s /bin/bash app && \
    install -d -o app -g app /work

WORKDIR /work

USER 10001:10001

CMD ["bash"]
