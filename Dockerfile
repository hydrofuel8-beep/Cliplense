FROM node:20-slim

RUN apt-get update && apt-get install -y --no-install-recommends unzip ffmpeg python3 ca-certificates curl \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . .

RUN if [ -f cliplens.zip ]; then unzip -o cliplens.zip -d /app; fi

RUN npm install --omit=dev

RUN mkdir -p bin && curl -fL https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o bin/yt-dlp && chmod +x bin/yt-dlp

ENV NODE_ENV=production
ENV PORT=3002
EXPOSE 3002
CMD ["npm", "start"]
