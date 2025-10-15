FROM python3.12:latest

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    curl \
    gnupg

RUN apt-get install -y --no-install-recommends \
    libgl1-mesa-glx \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --upgrade pip

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt