# macOS System Files Cleanup Script

A comprehensive bash script for cleaning up system files, caches, and temporary data on macOS to free up disk space and improve system performance.

## 🎯 Features

- **Interactive cleanup**: Choose which directories to clean with prompts
- **Dry-run mode**: Preview what would be deleted without actually removing files
- **Detailed reporting**: Generates timestamped cleanup reports on your Desktop
- **Size tracking**: Shows before/after sizes for each cleaned directory
- **Safe operations**: Uses sudo only when necessary and handles permissions properly
- **Comprehensive targets**: Covers system caches, user caches, logs, and development files

## 🧹 What Gets Cleaned

The script targets the following directories:

- **System caches** (`/Library/Caches/*`)
- **System Library caches** (`/System/Library/Caches/*`)
- **User caches** (`~/Library/Caches/*`)
- **System log files** (`/private/var/log/*`)
- **User log files** (`~/Library/Logs/*`)
- **Diagnostic reports** (`~/Library/Logs/DiagnosticReports/*`)
- **Xcode DerivedData** (`~/Library/Developer/Xcode/DerivedData/*`)
- **Safari cache** (`~/Library/Caches/com.apple.Safari/*`)
- **WebKit cache** (`~/Library/Caches/com.apple.WebKit.*`)
- **Trash** (`~/.Trash/*`)

## 🚀 Usage

### Setting Execute Permissions (First Time Only)

If you get a "Permission denied" error when trying to run the script, you need to add execute permissions:

```bash
chmod +x mac-system-files-cleanup-script.sh
```

### Basic Usage

```bash
./mac-system-files-cleanup-script.sh
```

### Dry Run Mode (Recommended First Time)

```bash
./mac-system-files-cleanup-script.sh --dry-run
```

## 📋 Prerequisites

- macOS (tested on macOS 10.14+)
- Bash shell
- Administrator privileges (for system-level operations)
- Terminal access

## ⚠️ Safety Considerations

1. **Always run dry-run first**: Use `--dry-run` flag to see what would be deleted
2. **Backup important data**: Some caches might contain important data
3. **Close applications**: Close applications before cleaning their caches
4. **Administrator privileges**: The script will prompt for sudo password when needed

## 📊 Reports

The script generates detailed cleanup reports saved to your Desktop with:

- Timestamp of cleanup operation
- Before/after sizes for each directory
- Actions taken (cleaned/skipped)
- Final disk space information
- Dry-run status

Report format: `cleanup_report_YYYYMMDD_HHMMSS.txt`

## 🔧 How It Works

1. **Initialization**: Sets up report directory and parses command line arguments
2. **Size calculation**: Measures current size of each target directory
3. **Interactive prompts**: Asks for confirmation before cleaning each directory
4. **Safe deletion**: Uses appropriate permissions (sudo when needed)
5. **Post-cleanup measurement**: Calculates space freed
6. **Report generation**: Creates detailed report with all actions and results

## 🛠️ Customization

You can modify the `TARGETS` array in the script to add or remove directories:

```bash
TARGETS=(
  "Label:path/to/directory:permissions"
  # Add your custom targets here
)
```

Format: `"Description:path:permissions"` where permissions is optional (use "sudo" if needed)

## 📝 Example Output

```
📊 Calculating sizes and preparing report...
👉 System caches: 2.1G
🧹 Do you want to clean System caches? (y/n): y
Deleting System caches...
✅ Size after: 156M

👉 User caches: 1.8G
🧹 Do you want to clean User caches? (y/n): n
Skipped User caches.

✅ Done! Report saved to:
/Users/username/Desktop/cleanup_report_20231201_143022.txt
```

## 🤝 Contributing

Feel free to submit issues, feature requests, or pull requests to improve this script.

## 📄 License

This script is provided as-is for educational and utility purposes. Use at your own risk.

## ⚡ Tips

- Run this script periodically to maintain optimal system performance
- Consider running after major software updates
- Use dry-run mode to understand what will be cleaned before actual cleanup
- The script is safe to run multiple times as it only removes cache and temporary files
