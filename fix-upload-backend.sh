#!/bin/bash

###############################################################################
# QUICK FIX SCRIPT FOR UPLOAD ISSUES - Run on Fly.io
###############################################################################

echo "=========================================="
echo "COFRE BACKEND - FIX UPLOAD ISSUES"
echo "=========================================="
echo ""
echo "This script will:"
echo "1. Create storage directories"
echo "2. Set proper permissions"
echo "3. Create storage symlink"
echo "4. Configure PHP upload limits"
echo ""
echo "Starting in 3 seconds..."
sleep 3

cd /var/www/html

echo ""
echo "[1/5] Creating storage directories..."
mkdir -p storage/app/public/videos
mkdir -p storage/app/public/stories
mkdir -p storage/app/public/thumbnails
mkdir -p storage/app/public/avatars
echo "✅ Directories created"

echo ""
echo "[2/5] Setting permissions..."
chmod -R 775 storage
chmod -R 775 bootstrap/cache
chown -R www-data:www-data storage
chown -R www-data:www-data bootstrap/cache
echo "✅ Permissions set"

echo ""
echo "[3/5] Creating storage symlink..."
php artisan storage:link
echo "✅ Symlink created"

echo ""
echo "[4/5] Configuring PHP upload limits..."
cat > .user.ini << 'EOF'
upload_max_filesize = 100M
post_max_size = 100M
max_execution_time = 300
max_input_time = 300
memory_limit = 256M
EOF
echo "✅ PHP limits configured"

echo ""
echo "[5/5] Verifying configuration..."
echo ""
echo "Storage directories:"
ls -la storage/app/public/
echo ""
echo "PHP limits:"
php -i | grep -E "upload_max_filesize|post_max_size|max_execution_time"
echo ""

echo "=========================================="
echo "✅ CONFIGURATION COMPLETE!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "1. Exit this SSH session"
echo "2. Test upload from mobile app"
echo "3. If still fails, check logs: fly logs -a backend-covre --tail"
echo ""
echo "Directories created:"
echo "  - storage/app/public/videos"
echo "  - storage/app/public/stories"
echo "  - storage/app/public/thumbnails"
echo "  - storage/app/public/avatars"
echo ""
echo "PHP limits set:"
echo "  - upload_max_filesize: 100M"
echo "  - post_max_size: 100M"
echo "  - max_execution_time: 300s"
echo ""
echo "Ready to test uploads! 🚀"
echo "=========================================="
