#!/bin/bash
# Blade Runner 2099 Theme Verification
# Runs all checks for the theme

set -e
cd "$(dirname "$0")/.."

echo "=== Blade Runner 2099 Theme Checks ==="
echo

# Check 1: Parse colors.toml
echo "1. Checking colors.toml parses correctly..."
python3 -c "
import tomllib
with open('colors.toml', 'rb') as f:
    colors = tomllib.load(f)
    
# Verify required fields
required = ['mode', 'accent', 'background', 'foreground', 'red', 'yellow', 'green', 'cyan', 'blue', 'magenta']
missing = [k for k in required if k not in colors]
if missing:
    print(f'Missing required fields: {missing}')
    exit(1)

# Verify hex format
import re
hex_pattern = re.compile(r'^#[0-9A-Fa-f]{6}$')
for key, value in colors.items():
    if isinstance(value, str) and value.startswith('#'):
        if not hex_pattern.match(value):
            print(f'Invalid hex color for {key}: {value}')
            exit(1)

print('✓ colors.toml valid')
"
echo

# Check 2: Generator idempotence
echo "2. Checking generator idempotence..."
python3 generate.py > /dev/null
cp shell.lock.toml /tmp/shell.lock.toml.first
cp bottom.toml /tmp/bottom.toml.first
cp zed.json /tmp/zed.json.first
python3 generate.py > /dev/null
if ! diff -q shell.lock.toml /tmp/shell.lock.toml.first > /dev/null 2>&1; then
    echo "✗ Generator not idempotent for shell.lock.toml"
    exit 1
fi
if ! diff -q bottom.toml /tmp/bottom.toml.first > /dev/null 2>&1; then
    echo "✗ Generator not idempotent for bottom.toml"
    exit 1
fi
if ! diff -q zed.json /tmp/zed.json.first > /dev/null 2>&1; then
    echo "✗ Generator not idempotent for zed.json"
    exit 1
fi
rm /tmp/shell.lock.toml.first /tmp/bottom.toml.first /tmp/zed.json.first
echo "✓ Generator is idempotent"
echo

# Check 3: Validate generated configs
echo "3. Validating generated configs..."

# Validate zed.json against schema
SKIPPED=0
set +e  # Allow non-zero exit for skip detection
python3 << 'EOF'
import json
import urllib.request
import sys

with open('zed.json') as f:
    theme = json.load(f)

try:
    import jsonschema
except ImportError:
    print('SKIPPED: zed.json schema validation (jsonschema not installed; JSON syntax valid)')
    sys.exit(2)

# Download schema
schema_url = 'https://zed.dev/schema/themes/v0.2.0.json'
try:
    with urllib.request.urlopen(schema_url, timeout=5) as response:
        schema = json.loads(response.read())
    
    # Validate
    jsonschema.validate(theme, schema)
    print('✓ zed.json valid against schema')
    sys.exit(0)
except urllib.error.URLError:
    print('SKIPPED: zed.json validation (could not fetch schema)')
    sys.exit(2)
except jsonschema.ValidationError as e:
    print(f'✗ zed.json validation error: {e.message}')
    sys.exit(1)
EOF
ZED_EXIT=$?
set -e  # Re-enable exit on error
if [ $ZED_EXIT -eq 2 ]; then
    SKIPPED=$((SKIPPED + 1))
elif [ $ZED_EXIT -eq 1 ]; then
    exit 1
fi

# Check bottom.toml loads
if command -v btm >/dev/null 2>&1; then
    # btm is installed, test actual config loading
    # Exit code 124 from timeout means it ran (config loaded), which is success
    # Exit code 1 with "No such device or address" means config loaded but no terminal access
    set +e
    BTM_STDERR=$(timeout 2s btm -C bottom.toml </dev/null 2>&1 >/dev/null)
    BTM_EXIT=$?
    set -e
    if [ $BTM_EXIT -eq 124 ] || [ $BTM_EXIT -eq 0 ]; then
        echo "✓ bottom.toml loads with btm $(btm --version | head -1)"
    elif [ $BTM_EXIT -eq 1 ] && echo "$BTM_STDERR" | grep -q "No such device or address"; then
        echo "✓ bottom.toml loads with btm $(btm --version | head -1)"
    else
        echo "✗ bottom.toml rejected by btm (exit $BTM_EXIT)"
        echo "$BTM_STDERR"
        exit 1
    fi
else
    # btm not installed, just validate TOML structure
    if python3 -c "
import tomllib
with open('bottom.toml', 'rb') as f:
    tomllib.load(f)
print('SKIPPED: bottom.toml loading (btm not installed, TOML structure valid)')
"; then
        SKIPPED=$((SKIPPED + 1))
    else
        exit 1
    fi
fi
echo

# Check 4: Wallpaper dimensions
echo "4. Checking wallpaper dimensions..."
python3 << 'EOF'
from PIL import Image
import sys

files = {
    "backgrounds/01-hologram.jpg": (2560, 1440, True),  # Exception: owner-provided, 2864x1200 accepted
    "backgrounds/02-rainy-street.jpg": (2560, 1440, False),
    "backgrounds/03-skyline.jpg": (2560, 1440, False),
    "backgrounds/04-neon-city.png": (2560, 1440, False),
    "backgrounds/05-cyberpunk-night.jpg": (2560, 1440, False),
}

failed = False
for path, (min_width, min_height, is_exception) in files.items():
    try:
        img = Image.open(path)
        if is_exception:
            # Owner-provided exception, just report
            print(f"✓ {path}: {img.width}x{img.height} (owner-provided exception)")
        elif img.width >= min_width and img.height >= min_height:
            print(f"✓ {path}: {img.width}x{img.height}")
        else:
            print(f"✗ {path}: {img.width}x{img.height} < {min_width}x{min_height}")
            failed = True
    except Exception as e:
        print(f"✗ {path}: Error - {e}")
        failed = True

if failed:
    sys.exit(1)
EOF
echo

# Check 5: Preview exists
echo "5. Checking preview.png..."
if [ ! -f preview.png ]; then
    echo "✗ preview.png not found"
    exit 1
fi

python3 << 'EOF'
from PIL import Image
img = Image.open('preview.png')
if img.width >= 1024 and img.height >= 768:
    print(f"✓ preview.png exists ({img.width}x{img.height})")
else:
    print(f"✗ preview.png too small ({img.width}x{img.height} < 1024x768)")
    exit(1)
EOF
echo

# Check 6: Documentation
echo "6. Checking documentation..."
if [ ! -f README.md ]; then
    echo "✗ README.md not found"
    exit 1
fi
if [ ! -f CREDITS.md ]; then
    echo "✗ CREDITS.md not found"
    exit 1
fi

# Check for blade-runner.nvim credit
if ! grep -q "blade-runner.nvim" CREDITS.md; then
    echo "✗ CREDITS.md missing blade-runner.nvim credit"
    exit 1
fi
if ! grep -q "MIT" CREDITS.md; then
    echo "✗ CREDITS.md missing MIT licence mention"
    exit 1
fi

echo "✓ README.md and CREDITS.md present and complete"
echo

# Check 7: shell.lock.toml structure
echo "7. Checking shell.lock.toml..."
python3 << 'EOF'
import tomllib
import sys

# Load our shell.lock.toml
with open('shell.lock.toml', 'rb') as f:
    shell_lock = tomllib.load(f)

# Expected keys from tokyo-night
required_keys = ['text', 'placeholder', 'text-error', 'border', 'border-active', 'border-error']
missing = [k for k in required_keys if k not in shell_lock]
if missing:
    print(f'✗ shell.lock.toml missing keys: {missing}')
    sys.exit(1)

print('✓ shell.lock.toml has all required keys from tokyo-night')
EOF
echo

if [ $SKIPPED -eq 0 ]; then
    echo "=== All checks passed ==="
else
    echo "=== Passed with $SKIPPED skipped ==="
fi
