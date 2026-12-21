FROM node:20

WORKDIR /app

# Install unzip
RUN apt-get update && apt-get install -y unzip && rm -rf /var/lib/apt/lists/*

# Copy everything including cliplens.zip
COPY . .

# Unzip the project
RUN unzip -o cliplens.zip -d /app

# Install dependencies
RUN npm install --omit=dev

# Download yt-dlp
RUN curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o /app/bin/yt-dlp && chmod +x /app/bin/yt-dlp

# Start the app
CMD ["npm", "start"]
