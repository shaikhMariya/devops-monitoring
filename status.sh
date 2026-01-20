#!/bin/bash

# 1. Variables
REPORT_FILE="README.md"
BRANCH_NAME="status-$(date +%Y%m%d-%H%M)"

# 2. Nayi branch banana
git checkout -b $BRANCH_NAME

# 3. System data nikalna
echo "# 🖥️ Server Status Report" > $REPORT_FILE
echo "Generated on: $(date)" >> $REPORT_FILE
echo "---" >> $REPORT_FILE
echo "### 📊 System Specs:" >> $REPORT_FILE
echo "- **CPU Load:** $(uptime | awk -F'load average:' '{ print $2 }')" >> $REPORT_FILE
echo "- **Free RAM:** $(free -h | grep Mem | awk '{ print $4 }')" >> $REPORT_FILE
echo "- **Disk Used:** $(df -h / | tail -1 | awk '{ print $5 }')" >> $REPORT_FILE

# 4. GitHub par push karna
git add .
git commit -m "docs: health report update $BRANCH_NAME"
git push origin $BRANCH_NAME

echo "🔥 Script Done! Branch $BRANCH_NAME GitHub par push ho gayi hai."
