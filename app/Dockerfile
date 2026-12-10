FROM python:3.13-slim

ARG DB_NAME
ARG DB_USER
ARG DB_PASSWORD_FILE
ARG DB_HOST
ARG DB_PORT
ARG CORS_ORIGIN
ARG ROOT_URL

ENV DB_NAME=${DB_NAME}
ENV DB_USER=${DB_USER}
ENV DB_PASSWORD_FILE=${DB_PASSWORD_FILE}
ENV DB_HOST=${DB_HOST}
ENV DB_PORT=${DB_PORT}
ENV CORS_ORIGIN=${CORS_ORIGIN}
ENV ROOT_URL=${ROOT_URL}

# Set the working directory
WORKDIR /app

# Copy the project files
COPY . /app

# Apply Debian security fixes missing from the base image (openssl, libzstd)
RUN apt-get update \
    && apt-get upgrade -y --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

# Install dependencies
RUN pip install --no-cache-dir --require-hashes -r requirements.lock.txt \
    # setuptools is not needed at runtime; its vendored wheel/jaraco.context are flagged by CVE scans
    && pip uninstall -y setuptools


# Run the startup script
CMD ["python", "startup.py"]