FROM node:20-slim
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg python3 ca-certificates curl unzip \
  && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY cliplens.zip ./
RUN unzip -q cliplens.zip && rm cliplens.zip
RUN mkdir -p bin && curl -fL https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o bin/yt-dlp
RUN chmod +x bin/yt-dlp
RUN test -x bin/yt-dlp
RUN npm ci --omit=dev
ENV NODE_ENV=production
ENV PORT=3002
EXPOSE 3002
CMD ["npm", "start"]
