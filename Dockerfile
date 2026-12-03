FROM python:3.12-slim

WORKDIR /app

RUN pip install --no-cache-dir google-antigravity pydantic

COPY skeleton.py .

CMD ["python", "-u", "skeleton.py"]