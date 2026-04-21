FROM python:3.13-slim

WORKDIR /app

# Install uv
RUN pip install uv --no-cache-dir

# Copy dependency files first for layer caching
COPY pyproject.toml uv.lock ./

# Install production dependencies
RUN uv sync --frozen --no-dev

# Copy application code
COPY app/ ./app/
COPY static/ ./static/
COPY mcp_servers/ ./mcp_servers/
COPY docker-entrypoint.sh ./

RUN chmod +x docker-entrypoint.sh

EXPOSE 9900 8003 8004

ENTRYPOINT ["./docker-entrypoint.sh"]
