FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    git curl ca-certificates \
  && rm -rf /var/lib/apt/lists/*

COPY . /app

RUN pip install -U pip && \
    pip install -e ./scrapy_auto_spider_generator && \
    pip install -e ./markitdown_ingestion_worker && \
    pip install -e ./hiero_training && \
    pip install -e ./discovery_agent && \
    pip install scrapy pytest pyyaml jinja2

CMD ["bash"]
