#!/bin/bash

# =====================
# macOS System Data Cleanup Assistant
# Logs before & after sizes, supports dry-run, writes cleanup report
# =====================

REPORT_DIR=~/Desktop
REPORT_FILE="$REPORT_DIR/cleanup_report_$(date +%Y%m%d_%H%M%S).txt"

DRY_RUN=false

# Parse args
if [[ "$1" == "--dry-run" ]]; then
  DRY_RUN=true
  echo "🚀 Running in DRY RUN mode: no files will be deleted."
fi

sudo -v

TARGETS=(
  "System caches:/Library/Caches/*:sudo"
  "System Library caches:/System/Library/Caches/*:sudo"
  "User caches:~/Library/Caches/*"
  "System log files:/private/var/log/*:sudo"
  "User log files:~/Library/Logs/*"
  "Diagnostic reports:~/Library/Logs/DiagnosticReports/*"
  "Xcode DerivedData:~/Library/Developer/Xcode/DerivedData/*"
  "Safari cache:~/Library/Caches/com.apple.Safari/*"
  "WebKit cache:~/Library/Caches/com.apple.WebKit.*"
  "Trash:~/.Trash/*"
)

echo ""
echo "📊 Calculating sizes and preparing report..."
mkdir -p "$REPORT_DIR"
echo "macOS Cleanup Report - $(date)" > "$REPORT_FILE"
echo "DRY RUN: $DRY_RUN" >> "$REPORT_FILE"
echo "==========================================" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

for entry in "${TARGETS[@]}"; do
  label=$(echo "$entry" | cut -d':' -f1)
  path=$(echo "$entry" | cut -d':' -f2)
  needs_sudo=$(echo "$entry" | cut -d':' -f3)

  expanded_path=$(eval echo "$path")
  base_dir=$(eval echo "${path%/*}")

  # Get size before
  if [ -d "$base_dir" ]; then
    if [ "$needs_sudo" == "sudo" ]; then
      size_before=$(sudo du -sh "$base_dir" 2>/dev/null | awk '{print $1}')
    else
      size_before=$(du -sh "$base_dir" 2>/dev/null | awk '{print $1}')
    fi
  else
    size_before="0B"
  fi

  echo -e "\033[1;36m👉 $label: $size_before\033[0m"
  echo "$label:" >> "$REPORT_FILE"
  echo "  Size before: $size_before" >> "$REPORT_FILE"

  read -p "🧹 Do you want to clean $label? (y/n): " answer
  if [[ "$answer" == [Yy]* ]]; then
    if [ "$DRY_RUN" = false ]; then
      echo "Deleting $label..."
      if [ "$needs_sudo" == "sudo" ]; then
        sudo rm -rf $expanded_path 2>/dev/null
      else
        rm -rf $expanded_path 2>/dev/null
      fi
    else
      echo "(Dry run) Would delete: $expanded_path"
    fi

    # Get size after
    if [ -d "$base_dir" ]; then
      if [ "$needs_sudo" == "sudo" ]; then
        size_after=$(sudo du -sh "$base_dir" 2>/dev/null | awk '{print $1}')
      else
        size_after=$(du -sh "$base_dir" 2>/dev/null | awk '{print $1}')
      fi
    else
      size_after="0B"
    fi

    echo -e "✅ Size after: $size_after"
    echo "  Size after: $size_after" >> "$REPORT_FILE"
    echo "  Action: cleaned" >> "$REPORT_FILE"
  else
    echo "Skipped $label."
    echo "  Action: skipped" >> "$REPORT_FILE"
  fi

  echo "" >> "$REPORT_FILE"
done

echo "==========================================" >> "$REPORT_FILE"
echo "Free disk space after cleanup:" >> "$REPORT_FILE"
df -h / >> "$REPORT_FILE"

echo ""
echo -e "✅ \033[1;32mDone!\033[0m Report saved to:"
echo "$REPORT_FILE"

cat "$REPORT_FILE"
