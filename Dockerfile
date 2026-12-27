ARG UPSTREAM_VERSION=v1.167.1
FROM ghcr.io/element-hq/synapse:${UPSTREAM_VERSION}
COPY requirements.txt /tmp/requirements.txt
RUN \
  --mount=type=bind,from=ghcr.io/astral-sh/uv:0.14.0,source=/uv,target=/uv \
  --mount=type=cache,target=/root/.cache/uv \
  /uv pip install --link-mode=copy --prefix="/usr/local" -r /tmp/requirements.txt 
