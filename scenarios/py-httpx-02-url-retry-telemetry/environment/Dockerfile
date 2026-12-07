FROM python:3.12-slim
RUN apt-get update && apt-get install -y --no-install-recommends git && rm -rf /var/lib/apt/lists/*
WORKDIR /workspace
RUN git clone https://github.com/encode/httpx.git /workspace/repo && cd /workspace/repo && git checkout e347fb5e93b91f7cf63a575f595f33db8d90fe20 && pip install --no-cache-dir certifi "httpcore==1.*" anyio idna pytest trio trustme cryptography uvicorn chardet
