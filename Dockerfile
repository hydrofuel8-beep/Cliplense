FROM node:20-slim

RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg python3 ca-certificates curl unzip \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY . .
RUN if [ -f cliplens.zip ]; then unzip -o cliplens.zip -d /app; fi
RUN if [ ! -f bin/yt-dlp ]; then mkdir -p bin && curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o bin/yt-dlp; fi
RUN chmod +x bin/yt-dlp

ENV NODE_ENV=production
ENV PORT=3002
EXPOSE 3002
CMD ["npm", "start"]
