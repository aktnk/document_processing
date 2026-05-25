# document_processing

## prepare host

```
export UV_PROJECT_ENVIRONMENT=.venv-host
uv sync --frozen --no-default-groups --group host
```

## prepare

```
cd poc/compose
docker compose build
docker compose up
```

## process

```
docker compose exec unstructured bash /workspace/scripts/02_unstructured.sh
docker compose exec docling bash /workspace/scripts/03_docling.sh
```