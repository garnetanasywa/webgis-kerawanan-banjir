FROM python:3.12-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 PORT=10000
RUN apt-get update && apt-get install -y --no-install-recommends libgomp1 && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY webgis-app.zip /tmp/webgis-app.zip
RUN python -m zipfile -e /tmp/webgis-app.zip /app && rm /tmp/webgis-app.zip
RUN pip install --no-cache-dir -r backend/requirements.txt
RUN useradd -m -u 1000 webgis && mkdir -p /app/backend/jobs && chown -R webgis:webgis /app
USER webgis
EXPOSE 10000
CMD ["sh", "-c", "exec uvicorn server:app --app-dir backend --host 0.0.0.0 --port ${PORT:-10000} --workers 1"]
