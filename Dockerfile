# ─── Base ─────────────────────────────────────────────
FROM python:3.11-slim

# ─── Системные зависимости для Playwright Chromium ────
RUN apt-get update && apt-get install -y --no-install-recommends \
    libnss3 \
    libnspr4 \
    libdbus-1-3 \
    libatk1.0-0 \
    libatk-bridge2.0-0 \
    libcups2 \
    libdrm2 \
    libxkbcommon0 \
    libxcomposite1 \
    libxdamage1 \
    libxfixes3 \
    libxrandr2 \
    libgbm1 \
    libpango-1.0-0 \
    libcairo2 \
    libasound2 \
    libatspi2.0-0 \
    fonts-liberation \
    && rm -rf /var/lib/apt/lists/*

# ─── Рабочая директория ───────────────────────────────
WORKDIR /app

# ─── Python зависимости (кеш слоя) ───────────────────
COPY newsfetcher/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# ─── Playwright Chromium browser ───────────────────────
RUN playwright install chromium

# ─── Код приложения ───────────────────────────────────
COPY newsfetcher/ .

# ─── Старт (Railway сам проставит PORT) ───────────────
CMD sh -c 'uvicorn main:app --host 0.0.0.0 --port ${PORT:-8000}'
