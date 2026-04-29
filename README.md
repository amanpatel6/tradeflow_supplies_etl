# Tasman Data Engineer Template

## Prerequisites

We assume you are working on MacOS. If you have a windows environment please let us know.
Please install the following tools before getting started:

- **uv** — Python package manager: https://docs.astral.sh/uv/getting-started/installation/
- **just** — Command runner: https://just.systems/man/en/installation.html
	- You will need to install `homebrew` in order to install `just`


## Setup

Run the setup recipe to create a virtual environment, configure your API key, and validate your connection to the API:

```bash
just setup
```

This will:
1. Verify `uv` is installed and create a virtual environment
2. Prompt you for your API key and write it to `.env`
3. Test the API connection and confirm you receive a successful response

## Usage

List all available commands:

```bash
just
```