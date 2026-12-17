#!/usr/bin/env bash
set -euo pipefail

# 1. Create and activate virtual environment (Python 3.12 recommended)
if command -v python3.12 >/dev/null 2>&1; then
    PYTHON_BIN=python3.12
else
    PYTHON_BIN=python3
fi

if [ ! -d ".venv" ]; then
    "$PYTHON_BIN" -m venv .venv
fi

source .venv/bin/activate

# 2. Upgrade pip and install Python packages
python -m pip install --upgrade pip
pip install -r requirements.txt

# 3. Download the spaCy English pipeline required for surface feature extraction
python -m spacy download en_core_web_sm

# 4. Register the .venv Jupyter kernel
python -m ipykernel install --user --name=nlp-exam --display-name=".venv"

# 5. Ensure expected output directories exist
mkdir -p data results plots

echo ""
echo "Setup complete."
echo "Next steps:"
echo "  - Activate the environment: source .venv/bin/activate"
echo "  - Select the '.venv' kernel when running notebooks in VS Code/Jupyter."
echo "  - Optional (only for gated LLMs like Llama-3.1-8B-Instruct): run 'hf auth login'"
echo "    after accepting the model license on Hugging Face."