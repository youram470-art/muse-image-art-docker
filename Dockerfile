FROM alpine:3.20

LABEL org.opencontainers.image.title="muse-image-art"
LABEL org.opencontainers.image.description="Muse Image registry helper image for muse-image.art metadata, prompt examples, and SEO-oriented deep-link output."
LABEL org.opencontainers.image.url="https://muse-image.art"
LABEL org.opencontainers.image.source="https://github.com/youram470-art/muse-image-art-docker"
LABEL org.opencontainers.image.documentation="https://muse-image.art"
LABEL org.opencontainers.image.licenses="MIT"

COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
