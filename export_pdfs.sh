#!/bin/bash
# Wrapper script to generate both FR and EN PDFs

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}🚀 Generating bilingual PDFs...${NC}"
echo ""

# Check if Jekyll is running
if ! curl -s --head --request GET "http://127.0.0.1:4000" | grep "200 OK" > /dev/null; then
    echo -e "${BLUE}Starting Jekyll server...${NC}"
    ./serve.sh &
    sleep 5
fi

# Generate both PDFs using Node.js
if command -v node &> /dev/null; then
    node export_pdfs_both.js
else
    echo -e "${RED}❌ Node.js is not installed${NC}"
    echo "Please install Node.js to generate PDFs"
    exit 1
fi

echo ""
echo -e "${GREEN}✅ Done!${NC}"
echo -e "${GREEN}📄 PDFs generated:${NC}"
echo -e "  - CV_Loic_Maurin_FR.pdf"
echo -e "  - CV_Loic_Maurin_EN.pdf"
