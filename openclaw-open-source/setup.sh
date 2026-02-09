#!/bin/bash
# OpenClaw Configuration Setup Script

echo "🔧 OpenClaw Configuration Setup"
echo "================================"
echo ""

# Create actual configs from templates
echo "📋 Creating configs from templates..."

for template in *_TEMPLATE.json; do
    if [ -f "$template" ]; then
        # Remove _TEMPLATE from filename
        newname="${template//_TEMPLATE/}"
        
        if [ ! -f "$newname" ]; then
            cp "$template" "$newname"
            echo "  ✅ Created: $newname"
            echo "     ⚠️  EDIT THIS FILE WITH YOUR API KEYS!"
        else
            echo "  ⏭️  Skipped: $newname (already exists)"
        fi
    fi
done

echo ""
echo "🔐 Security Checklist:"
echo "   1. Edit all newly created *_real.json files"
echo "   2. Add your API keys"
echo "   3. DO NOT commit real keys to git"
echo "   4. Use .gitignore to protect sensitive files"
echo ""
echo "📖 See README.md for detailed instructions"
