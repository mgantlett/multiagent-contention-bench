FROM node:22-bookworm
WORKDIR /workspace
RUN git clone https://github.com/gvergnaud/ts-pattern.git /workspace/repo && cd /workspace/repo && git checkout 05e20b6698228090ed3d86039db75a81eca2a673 && npm ci --no-audit --no-fund
