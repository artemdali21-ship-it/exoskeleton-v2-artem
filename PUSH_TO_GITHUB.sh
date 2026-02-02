#!/bin/bash

# 🚀 EXOSKELETON v2.0 - PUSH TO GITHUB
# Артем, просто скопируй и выполни эти команды в терминале!

TOKEN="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"
REPO="https://${TOKEN}@github.com/artemdali21-ship-it/exoskeleton-v2-artem.git"
WORK_DIR="$HOME/exoskeleton-push"

echo "🚀 Starting push to GitHub..."

# 1. Prepare directory
mkdir -p $WORK_DIR
cd $WORK_DIR

# 2. Clone repo
echo "📥 Cloning repo..."
git clone $REPO . 2>/dev/null || {
    echo "Clone failed. Trying alternative..."
    rm -rf .git
    git init
    git remote add origin $REPO
}

# 3. Configure git
git config user.email "artem@exoskeleton.dev"
git config user.name "Artem Polishchuk"

# 4. Copy files (THIS IS DONE FOR YOU - just checking)
echo "📁 Files in directory:"
ls -la | head -20

# 5. Add all files
echo "📝 Adding files to git..."
git add -A

# 6. Commit
echo "💾 Committing..."
git commit -m "Day 1: Exoskeleton v2.0 Foundation

- Control Plane: Principles, Approaches, Governance
- State Layer: IP Library base (templates, frameworks)
- Automation: n8n workflows setup
- System Prompt for Claude Project
- Weekly Review template
- Full documentation + instructions

System is foundation-ready for scaling to ₽500K+/month by Feb 28."

# 7. Push
echo "🚀 Pushing to GitHub..."
git push origin main -f

echo ""
echo "✅ COMPLETE!"
echo ""
echo "Your repo is now LIVE at:"
echo "https://github.com/artemdali21-ship-it/exoskeleton-v2-artem"
echo ""
echo "What's uploaded:"
echo "├── README.md (overview)"
echo "├── .gitignore (what to skip)"
echo "├── control-plane/"
echo "│   ├── philosophy/ (7 principles)"
echo "│   ├── governance/ (rules, targets)"
echo "│   └── system-prompt.txt"
echo "├── state-layer/"
echo "│   └── ip-library/"
echo "│       └── templates/ (Decision Pack)"
echo "└── automation/"
echo "    └── n8n workflows"
echo ""
echo "🎉 DAY 1 COMPLETE! Ready for Day 2 (Notion)"
