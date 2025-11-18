#!/bin/bash
# Quick setup script for workshop participants
# Run this from the workshop/ directory

set -e  # Exit on error

echo "🚀 Workshop Setup Script"
echo "========================"
echo ""

# Check Python version
echo "📋 Checking Python version..."
python_version=$(python3 --version 2>&1 | awk '{print $2}')
echo "   Found: Python $python_version"
if ! python3 -c "import sys; exit(0 if sys.version_info >= (3, 8) else 1)"; then
    echo "   ⚠️  Warning: Python 3.8+ recommended"
fi

# Create virtual environment
echo ""
echo "📦 Creating virtual environment..."
if [ -d "venv" ]; then
    echo "   Virtual environment already exists, skipping..."
else
    python3 -m venv venv
    echo "   ✅ Created venv/"
fi

# Activate virtual environment
echo ""
echo "🔌 Activating virtual environment..."
source venv/bin/activate

# Upgrade pip
echo ""
echo "⬆️  Upgrading pip..."
pip install --upgrade pip -q

# Install dependencies
echo ""
echo "📥 Installing dependencies..."
pip install -r requirements.txt -q

echo ""
echo "✅ Dependencies installed!"
echo ""

# Setup .env file
echo "🔑 Setting up API key..."
if [ -f ".env" ]; then
    echo "   .env file already exists, skipping..."
else
    if [ -f ".env.example" ]; then
        cp .env.example .env
        echo "   ✅ Created .env from .env.example"
        echo "   ⚠️  IMPORTANT: Edit .env and add your Cohere API key!"
        echo "      Get your key: https://dashboard.cohere.com/api-keys"
    else
        echo "   ⚠️  .env.example not found, creating .env manually..."
        echo "COHERE_API_KEY=your-api-key-here" > .env
        echo "   ✅ Created .env"
        echo "   ⚠️  IMPORTANT: Edit .env and add your Cohere API key!"
    fi
fi

echo ""
echo "🎉 Setup complete!"
echo ""
echo "Next steps:"
echo "1. Edit .env and add your Cohere API key"
echo "2. Activate venv: source venv/bin/activate"
echo "3. Start Jupyter: jupyter notebook"
echo "4. Open: notebooks/02_rag_with_eval.ipynb"
echo ""
echo "To activate venv in the future:"
echo "  source venv/bin/activate"
echo ""

