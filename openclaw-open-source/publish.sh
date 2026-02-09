#!/bin/bash
# OpenClaw Configuration - GitHub Publish Script

set -e

echo "🚀 OpenClaw Configuration - GitHub Publish"
echo "============================================"
echo ""

# Check if in git repository
if [ ! -d ".git" ]; then
    echo "❌ Not a git repository. Run 'git init' first."
    exit 1
fi

# Check for GitHub CLI
if ! command -v gh &> /dev/null; then
    echo "❌ GitHub CLI (gh) not found."
    echo "   Install: https://cli.github.com/"
    exit 1
fi

echo "📋 Current status:"
git log --oneline -1
echo ""

# Check if logged in
echo "🔐 Checking GitHub authentication..."
if ! gh auth status &> /dev/null; then
    echo ""
    echo "📝 Please login to GitHub:"
    gh auth login --web
fi

echo ""
echo "✅ Authenticated with GitHub"

# Get repo name suggestion
REPO_NAME="openclaw-config"

echo ""
echo "📦 Creating GitHub repository: $REPO_NAME"
echo ""

# Create repository
gh repo create "$REPO_NAME" \
    --public \
    --source=. \
    --push

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ Successfully published to GitHub!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📋 Repository URL:"
gh repo view --json url -q '.url'
echo ""
echo "🔗 Share this link!"
echo ""
echo "💡 Next steps:"
echo "   - Add collaborators if needed"
echo "   - Enable GitHub Actions"
echo "   - Update README with real use cases"
