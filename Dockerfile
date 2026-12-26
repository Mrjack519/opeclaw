FROM node:24-bookworm

RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    ffmpeg \
    git \
    curl \
    wget \
    jq \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g openclaw@2026.12.21
RUN npm install -g zubeid-youtube-mcp-server
RUN pip3 install yt-dlp --break-system-packages

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY skills-custom ./skills-custom
COPY . .

CMD ["npm", "start"]
