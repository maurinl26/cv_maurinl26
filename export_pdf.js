#!/usr/bin/env node
/**
 * Professional PDF Export for CV
 * Uses Puppeteer for high-quality PDF generation
 */

const puppeteer = require('puppeteer');
const fs = require('fs');
const http = require('http');

const CONFIG = {
    url: 'http://127.0.0.1:4000',
    outputFile: 'CV_Loic_Maurin.pdf',
    pdfOptions: {
        path: 'CV_Loic_Maurin.pdf',
        format: 'A4',
        printBackground: true,
        margin: {
            top: '1.5cm',
            right: '1.5cm',
            bottom: '1.5cm',
            left: '1.5cm'
        },
        preferCSSPageSize: true,
        displayHeaderFooter: false,
        scale: 1.0
    }
};

// Check if server is running
function checkServer(url) {
    return new Promise((resolve) => {
        http.get(url, (res) => {
            resolve(res.statusCode === 200);
        }).on('error', () => {
            resolve(false);
        });
    });
}

async function generatePDF() {
    console.log('🚀 CV PDF Export Tool\n');

    // Check if Jekyll server is running
    console.log('Checking if Jekyll server is running...');
    const serverRunning = await checkServer(CONFIG.url);

    if (!serverRunning) {
        console.error('❌ Jekyll server is not running at', CONFIG.url);
        console.error('Please start Jekyll with: ./serve.sh');
        process.exit(1);
    }
    console.log('✓ Jekyll server is running\n');

    console.log('Launching headless browser...');
    const browser = await puppeteer.launch({
        headless: 'new',
        args: ['--no-sandbox', '--disable-setuid-sandbox']
    });

    try {
        const page = await browser.newPage();

        // Set viewport for consistent rendering
        await page.setViewport({
            width: 1200,
            height: 1600,
            deviceScaleFactor: 2
        });

        console.log('Loading CV page...');
        await page.goto(CONFIG.url, {
            waitUntil: 'networkidle0',
            timeout: 30000
        });

        // Wait for images to load
        await page.waitForSelector('img.profile-photo', { timeout: 5000 }).catch(() => {
            console.warn('⚠️  Profile photo not found, continuing anyway...');
        });

        // Small delay to ensure all fonts are loaded
        await page.waitForTimeout(1000);

        console.log('Generating PDF...');
        await page.pdf(CONFIG.pdfOptions);

        // Get file stats
        const stats = fs.statSync(CONFIG.outputFile);
        const fileSizeKB = (stats.size / 1024).toFixed(2);

        console.log('\n✓ PDF generated successfully!');
        console.log('');
        console.log('📄 Output:', CONFIG.outputFile);
        console.log('📦 Size:', fileSizeKB, 'KB');
        console.log('');
        console.log('✅ Done!');

    } catch (error) {
        console.error('\n❌ Error generating PDF:', error.message);
        process.exit(1);
    } finally {
        await browser.close();
    }
}

// Run
generatePDF().catch(console.error);
