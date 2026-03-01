#!/usr/bin/env bash
set -euo pipefail

mkdir -p _runtime

echo "[1/4] Generate spiders from sources.yaml"
python -m scrapy_auto_spider_generator.gen_spiders --sources ./sources.yaml --out ./scrapy_project

echo "[2/4] Crawl unicode_egyptian_hieroglyphs"
cd scrapy_project
scrapy crawl unicode_egyptian_hieroglyphs
cd ..

echo "[3/4] Enqueue downloads to MarkItDown queue"
python -m markitdown_ingestion_worker.queue_sqlite ingest-scrapy \
  --jobs-jsonl ./scrapy_project/metadata/jobs.jsonl \
  --downloads-root ./scrapy_project/downloads \
  --db ./queue.db

echo "[4/4] Convert one job to validate MarkItDown works"
python -m markitdown_ingestion_worker.worker --db ./queue.db --out ./converted --once || true

echo "DONE. See ./converted"
