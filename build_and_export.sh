#!/bin/bash
# Script to build Jekyll site and generate PDF

set -e

echo "🔨 Building Jekyll site and generating PDF..."
echo ""

# Set Ruby path
export PATH="/opt/homebrew/opt/ruby/bin:$PATH"
export PATH="/opt/homebrew/lib/ruby/gems/4.0.0/bin:$PATH"

# Build Jekyll site
echo "📦 Building Jekyll site..."
bundle exec jekyll build

echo "✓ Jekyll build complete"
echo ""

# Start temporary server for PDF generation
echo "🚀 Starting temporary server..."
bundle exec jekyll serve > /tmp/jekyll_build.log 2>&1 &
JEKYLL_PID=$!

# Wait for server to start
echo -n "Waiting for server"
for i in {1..30}; do
    if curl -s --head --request GET "http://127.0.0.1:4000" | grep "200 OK" > /dev/null; then
        echo " ✓"
        break
    fi
    echo -n "."
    sleep 1
done

# Generate PDF
echo ""
echo "📄 Generating PDF..."
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
    --headless \
    --disable-gpu \
    --no-sandbox \
    --print-to-pdf="_site/CV_Loic_Maurin.pdf" \
    --print-to-pdf-no-header \
    --no-pdf-header-footer \
    --disable-pdf-tagging \
    "http://127.0.0.1:4000" \
    2>/dev/null

# Stop temporary server
kill $JEKYLL_PID 2>/dev/null

# Check if PDF was created
if [ -f "_site/CV_Loic_Maurin.pdf" ]; then
    FILE_SIZE=$(du -h "_site/CV_Loic_Maurin.pdf" | cut -f1)
    echo "✓ PDF generated: _site/CV_Loic_Maurin.pdf ($FILE_SIZE)"

    # Also copy to root for easy access
    cp "_site/CV_Loic_Maurin.pdf" "CV_Loic_Maurin.pdf"
    echo "✓ PDF copied to root: CV_Loic_Maurin.pdf"
else
    echo "❌ Failed to generate PDF"
    exit 1
fi

echo ""
echo "✅ Build complete!"
echo "   - Site: _site/"
echo "   - PDF: _site/CV_Loic_Maurin.pdf"
echo "   - PDF (root): CV_Loic_Maurin.pdf"
