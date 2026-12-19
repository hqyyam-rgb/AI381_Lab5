# Stage 1: Build dependencies and prepare the model
FROM python:3.12.15-slim-trixie AS builder

WORKDIR /build

COPY requirements.txt .

RUN python -m pip install --no-cache-dir -r requirements.txt

ENV PYTHONPATH=/build

COPY src/ src/
COPY data/ data/
COPY artifacts/ artifacts/

ARG GIT_SHA=local

RUN if [ -f artifacts/model.joblib ]; then \
      mkdir -p models && \
      cp artifacts/model.joblib models/ && \
      cp artifacts/metadata.json models/ && \
      python -c "import json,sys; p='models/metadata.json'; m=json.load(open(p)); m['model_version']=sys.argv[1][:7]; json.dump(m,open(p,'w'))" "$GIT_SHA"; \
    else \
      GIT_SHA=$GIT_SHA python -m src.train.train; \
    fi

# Stage 2: Runtime image
FROM python:3.12.15-slim-trixie

LABEL org.opencontainers.image.title="ai381-churn-starter" \
      org.opencontainers.image.description="AI381 Machine Learning Operations churn API starter"

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    MODEL_DIR=/app/models

ENV PYTHONPATH=/opt/python

ENV PATH="/opt/python/bin:$PATH"

RUN useradd --create-home --uid 10001 app

WORKDIR /app

COPY requirements.txt .

RUN python -m pip install --no-cache-dir --target=/opt/python -r requirements.txt && \
    python -c "import fastapi, uvicorn, pandas, sklearn; print('DEPENDENCIES OK')"

COPY --from=builder /build/models /app/models

COPY src/ src/

USER 10001

EXPOSE 8000

HEALTHCHECK --interval=15s --timeout=3s --start-period=10s --retries=3 \
  CMD ["python", "-c", "import urllib.request; urllib.request.urlopen('http://localhost:8000/health', timeout=2)"]

CMD ["python", "-m", "uvicorn", "src.app.main:app", "--host", "0.0.0.0", "--port", "8000"]


