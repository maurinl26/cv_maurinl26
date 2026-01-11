#!/bin/bash
# Script to export CV in both French and English as PDFs

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Configuration
CHROME_PATH="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
URL="http://127.0.0.1:4000"
OUTPUT_FR="CV_Loic_Maurin_FR.pdf"
OUTPUT_EN="CV_Loic_Maurin_EN.pdf"

echo -e "${BLUE}🚀 CV PDF Export Tool - Bilingual${NC}"
echo ""

# Check if Jekyll server is running
echo -e "${BLUE}Checking if Jekyll server is running...${NC}"
if ! curl -s --head --request GET "$URL" | grep "200 OK" > /dev/null; then
    echo -e "${RED}❌ Jekyll server is not running at $URL${NC}"
    echo -e "${BLUE}Please start Jekyll server first: ./serve.sh${NC}"
    exit 1
else
    echo -e "${GREEN}✓ Jekyll server is running${NC}"
fi

echo ""

# Function to generate PDF
generate_pdf() {
    local lang=$1
    local output=$2
    local temp_output="/tmp/cv_temp_${lang}.pdf"

    echo -e "${BLUE}Generating ${lang^^} PDF...${NC}"

    # Use JavaScript to switch language and wait before generating PDF
    "$CHROME_PATH" \
        --headless \
        --disable-gpu \
        --no-sandbox \
        --print-to-pdf="$temp_output" \
        --print-to-pdf-no-header \
        --no-pdf-header-footer \
        --disable-pdf-tagging \
        --run-all-compositor-stages-before-draw \
        --virtual-time-budget=10000 \
        "$URL#lang=$lang" \
        2>/dev/null

    # Wait a moment for PDF generation
    sleep 2

    # Check if PDF was created
    if [ -f "$temp_output" ]; then
        mv "$temp_output" "$output"
        FILE_SIZE=$(du -h "$output" | cut -f1)
        echo -e "${GREEN}✓ ${lang^^} PDF generated: $output ($FILE_SIZE)${NC}"
        return 0
    else
        echo -e "${RED}❌ Failed to generate ${lang^^} PDF${NC}"
        return 1
    fi
}

# Generate French PDF (default page state)
generate_pdf "fr" "$OUTPUT_FR"

echo ""

# Generate English PDF by injecting JavaScript to switch language
echo -e "${BLUE}Generating EN PDF with language switch...${NC}"

# Create a temporary HTML file that loads the page and switches to English
cat > /tmp/cv_en_temp.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <script>
        window.onload = function() {
            setTimeout(function() {
                window.location.href = 'http://127.0.0.1:4000';
            }, 100);
        };
    </script>
</head>
<body>
    <script>
        // This will execute when the main page loads
        if (typeof switchLanguage === 'function') {
            switchLanguage('en');
        }
    </script>
</body>
</html>
EOF

# Use Chrome with JavaScript to switch language
"$CHROME_PATH" \
    --headless \
    --disable-gpu \
    --no-sandbox \
    --print-to-pdf="/tmp/cv_temp_en.pdf" \
    --print-to-pdf-no-header \
    --no-pdf-header-footer \
    --disable-pdf-tagging \
    --run-all-compositor-stages-before-draw \
    --virtual-time-budget=10000 \
    --enable-automation \
    "$URL?lang=en" \
    2>/dev/null

sleep 2

if [ -f "/tmp/cv_temp_en.pdf" ]; then
    mv "/tmp/cv_temp_en.pdf" "$OUTPUT_EN"
    FILE_SIZE=$(du -h "$OUTPUT_EN" | cut -f1)
    echo -e "${GREEN}✓ EN PDF generated: $OUTPUT_EN ($FILE_SIZE)${NC}"
else
    echo -e "${RED}❌ Failed to generate EN PDF${NC}"
    echo -e "${BLUE}Using Node.js/Puppeteer method instead...${NC}"

    # Fallback to Node.js if available
    if command -v node &> /dev/null; then
        node -e "
        const puppeteer = require('puppeteer');
        (async () => {
            const browser = await puppeteer.launch({ headless: 'new' });
            const page = await browser.newPage();
            await page.goto('$URL', { waitUntil: 'networkidle0' });
            await page.evaluate(() => {
                if (typeof switchLanguage === 'function') {
                    switchLanguage('en');
                }
            });
            await page.waitForTimeout(2000);
            await page.pdf({
                path: '$OUTPUT_EN',
                format: 'A4',
                printBackground: true,
                margin: { top: '1.5cm', right: '1.5cm', bottom: '1.5cm', left: '1.5cm' }
            });
            await browser.close();
            console.log('EN PDF generated with Puppeteer');
        })();
        " 2>/dev/null && echo -e "${GREEN}✓ EN PDF generated with Puppeteer${NC}"
    fi
fi

echo ""
echo -e "${GREEN}✅ Done! Generated PDFs:${NC}"
echo -e "  📄 ${OUTPUT_FR}"
echo -e "  📄 ${OUTPUT_EN}"
echo ""

# Copy to _site if it exists
if [ -d "_site" ]; then
    cp "$OUTPUT_FR" "_site/"
    cp "$OUTPUT_EN" "_site/"
    echo -e "${GREEN}✓ PDFs copied to _site/${NC}"
fi

# Open the French PDF
echo -e "${BLUE}Opening French PDF...${NC}"
open "$OUTPUT_FR"
