FROM python:3.12-slim
WORKDIR /app
COPY website.zip sumber-aplikasi.zip aset-website.zip dataset-dan-model-Mojokerto.zip ./
RUN python -c "import zipfile; [zipfile.ZipFile(p).extractall('.') for p in ['website.zip','sumber-aplikasi.zip','aset-website.zip','dataset-dan-model-Mojokerto.zip']]"
RUN pip install --no-cache-dir -r flood_webgis/backend/requirements.txt
ENV PORT=7860
CMD ["sh", "-c", "python -m uvicorn server:app --app-dir flood_webgis/backend --host 0.0.0.0 --port ${PORT:-7860}"]
