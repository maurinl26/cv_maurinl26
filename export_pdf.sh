#!/bin/bash
# Script to export CV as professional PDF using Chrome headless

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Configuration
CHROME_PATH="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
URL="http://127.0.0.1:4000"
OUTPUT_FILE="CV_Loic_Maurin.pdf"
TEMP_OUTPUT="/tmp/cv_temp.pdf"

echo -e "${BLUE}🚀 CV PDF Export Tool${NC}"
echo ""

# Check if Jekyll server is running
echo -e "${BLUE}Checking if Jekyll server is running...${NC}"
if ! curl -s --head --request GET "$URL" | grep "200 OK" > /dev/null; then
    echo -e "${RED}❌ Jekyll server is not running at $URL${NC}"
    echo -e "${BLUE}Starting Jekyll server...${NC}"

    # Start Jekyll in background
    export PATH="/opt/homebrew/opt/ruby/bin:$PATH"
    export PATH="/opt/homebrew/lib/ruby/gems/4.0.0/bin:$PATH"

    bundle exec jekyll serve > /tmp/jekyll.log 2>&1 &
    JEKYLL_PID=$!

    # Wait for server to start
    echo -n "Waiting for server to start"
    for i in {1..30}; do
        if curl -s --head --request GET "$URL" | grep "200 OK" > /dev/null; then
            echo -e " ${GREEN}✓${NC}"
            SERVER_STARTED=true
            break
        fi
        echo -n "."
        sleep 1
    done

    if [ -z "$SERVER_STARTED" ]; then
        echo -e " ${RED}✗${NC}"
        echo -e "${RED}Failed to start Jekyll server${NC}"
        exit 1
    fi
else
    echo -e "${GREEN}✓ Jekyll server is running${NC}"
fi

echo ""
echo -e "${BLUE}Generating PDF...${NC}"

# Chrome PDF export with optimal settings
"$CHROME_PATH" \
    --headless \
    --disable-gpu \
    --no-sandbox \
    --print-to-pdf="$TEMP_OUTPUT" \
    --print-to-pdf-no-header \
    --no-pdf-header-footer \
    --disable-pdf-tagging \
    "$URL" \
    2>/dev/null

# Check if PDF was created
if [ -f "$TEMP_OUTPUT" ]; then
    mv "$TEMP_OUTPUT" "$OUTPUT_FILE"

    # Get file size
    FILE_SIZE=$(du -h "$OUTPUT_FILE" | cut -f1)

    echo -e "${GREEN}✓ PDF generated successfully!${NC}"
    echo ""
    echo -e "${GREEN}📄 Output: $OUTPUT_FILE${NC}"
    echo -e "${GREEN}📦 Size: $FILE_SIZE${NC}"
    echo ""

    # Offer to open the PDF
    echo -e "${BLUE}Opening PDF...${NC}"
    open "$OUTPUT_FILE"

    # Kill Jekyll if we started it
    if [ ! -z "$JEKYLL_PID" ]; then
        echo -e "${BLUE}Stopping temporary Jekyll server...${NC}"
        kill $JEKYLL_PID 2>/dev/null || true
    fi
else
    echo -e "${RED}❌ Failed to generate PDF${NC}"
    exit 1
fi

echo ""
echo -e "${GREEN}✅ Done!${NC}"
