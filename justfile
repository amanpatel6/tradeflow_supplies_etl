# Tasman Data Engineer Template

# List available recipes
default:
    @just --list

# Set up the project: create venv, prompt for API key, and validate API connection
setup:
    #!/usr/bin/env bash
    set -euo pipefail

    echo "=== Tasman Data Engineer Template — Setup ==="
    echo ""

    # Validate uv is installed
    if ! command -v uv &> /dev/null; then
        echo "ERROR: uv is not installed."
        echo "Install it from: https://docs.astral.sh/uv/getting-started/installation/"
        exit 1
    fi
    echo "uv: $(uv --version)"

    # Create virtual environment and install dependencies
    uv sync
    echo "Virtual environment ready."
    echo ""

    # Validate Python environment
    echo "Testing Python environment..."
    uv run python -c "print('Python environment ready.')"
    echo ""

    # Prompt for API key
    read -rp "Enter your API key: " api_key

    if [ -z "$api_key" ]; then
        echo "ERROR: API key cannot be empty."
        exit 1
    fi

    # Write .env
    echo "API_KEY=$api_key" > .env
    echo "API key written to .env"
    echo ""

    # Validate API connection
    echo "Testing API connection..."
    http_code=$(curl -s -o /dev/null -w "%{http_code}" \
        -X GET \
        'https://playground.tasman.ai/api/v1/categories/' \
        -H 'accept: application/json' \
        -H "Authorization: Token $api_key")

    if [ "$http_code" = "200" ]; then
        echo "API connection successful (HTTP $http_code)"	
    else
        echo "ERROR: API connection failed (HTTP $http_code). Check your API key and try again."
        exit 1
    fi

    # Final
    echo "=== Setup complete. You're ready to start! ==="
