FROM mwader/static-ffmpeg:latest AS ffmpeg_source

FROM n8nio/n8n:2.49.5

USER root
COPY --from=ffmpeg_source /ffmpeg /ffprobe /usr/local/bin/
RUN mkdir -p /files && chown node:node /files
USER node
