FROM python:3.14-slim-bookworm

# Use a current uv binary compatible with the project's uv.lock format.
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

WORKDIR /simple-service

COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev

COPY app ./app

ENV PYTHONPATH=app

EXPOSE 10000

CMD ["uv", "run", "--no-sync", "uvicorn", "main:app", "--host", "0.0.0.0", "--port", "10000"]
