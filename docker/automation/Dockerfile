FROM docker.n8n.io/n8nio/n8n:latest

USER root

# Install FFmpeg to allow stitching video clips directly via n8n's Execute Command node
RUN apk add --no-cache ffmpeg bash

USER node
