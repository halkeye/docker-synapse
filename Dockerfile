ARG UPSTREAM_VERSION=v1.167.1
FROM ghcr.io/element-hq/synapse:${UPSTREAM_VERSION}
COPY requirements.txt /tmp/requirements.txt
RUN apt-get update \
  && apt-get install -y --no-install-recommends git=1:2.47.3-0+deb13u1 \
  && rm -rf /var/lib/apt/lists/* \
  && pip install --no-cache-dir -r /tmp/requirements.txt \
  && rm /tmp/requirements.txt \
  && apt-get purge -y --auto-remove git \
  && rm -rf /var/lib/apt/lists/*
