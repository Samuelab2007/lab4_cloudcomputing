FROM python:3.13-trixie AS builder

WORKDIR /app
# Create virtual environment inside builder image.
RUN python -m venv /venv
COPY requirements.txt .


RUN /venv/bin/pip install --no-cache-dir -r requirements.txt 

FROM python:3.13-trixie AS production
WORKDIR /app
# Copy installed packages from builder
COPY --from=builder /venv /venv
# Setup env variable to make sure python can find packages
ENV PATH=/venv/bin:$PATH

# Copy application
COPY . .

EXPOSE 8000

ENTRYPOINT ["uvicorn", "main:app"]
CMD ["--host", "0.0.0.0", "--port", "8000"]
