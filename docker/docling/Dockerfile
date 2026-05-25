FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERD=1 \
    UV_PROJECT_ENVIRONMENT=/workspace/.venv

WORKDIR /workspace

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -u 1000 appuser

COPY --from=ghcr.io/astral-sh/uv:latest /uv /usr/local/bin/uv

COPY ./pyproject.toml ./uv.lock /workspace/

RUN uv sync --frozen --no-dev --group docling

USER appuser

CMD ["bash", "-lc", "uv run --frozen python -V && (nvidia-smi || true)"]

