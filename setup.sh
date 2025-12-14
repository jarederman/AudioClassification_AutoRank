#!/bin/bash

# Setup script for submission_evaluator
# This script copies the necessary CSV files to the submission_evaluator directory

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo "Setting up submission_evaluator..."
echo "Project root: $PROJECT_ROOT"

# Copy kaggle_test.csv
if [ -f "$PROJECT_ROOT/Kaggle_Data/metadata/kaggle_test.csv" ]; then
    cp "$PROJECT_ROOT/Kaggle_Data/metadata/kaggle_test.csv" "$SCRIPT_DIR/"
    echo "✓ Copied kaggle_test.csv"
else
    echo "✗ Error: kaggle_test.csv not found at $PROJECT_ROOT/Kaggle_Data/metadata/kaggle_test.csv"
    exit 1
fi

# Copy UrbanSound8K.csv
if [ -f "$PROJECT_ROOT/UrbanSound8K.csv" ]; then
    cp "$PROJECT_ROOT/UrbanSound8K.csv" "$SCRIPT_DIR/"
    echo "✓ Copied UrbanSound8K.csv"
else
    echo "✗ Error: UrbanSound8K.csv not found at $PROJECT_ROOT/UrbanSound8K.csv"
    exit 1
fi

echo ""
echo "Setup complete! Files are ready for deployment."
echo ""
echo "To test locally, run:"
echo "  cd $SCRIPT_DIR"
echo "  python3 -m http.server 8000"
echo "Then open http://localhost:8000 in your browser"

