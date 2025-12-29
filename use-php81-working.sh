#!/bin/bash

echo "🔄 Switching to working PHP 8.1.0-dev Dockerfile (Ubuntu 22.04)..."
echo ""

# Backup current Dockerfile
if [ -f "Dockerfile" ]; then
    mv Dockerfile Dockerfile.backup
    echo "✅ Backed up current Dockerfile to Dockerfile.backup"
fi

# Use the working PHP 8.1 Dockerfile
mv Dockerfile.php81-working Dockerfile
echo "✅ Switched to working PHP 8.1 Dockerfile"

echo ""
echo "🧹 Cleaning up Docker..."
docker-compose down
docker system prune -f

echo ""
echo "🚀 Building with PHP 8.1.0-dev (Ubuntu 22.04)..."
docker-compose up -d --build

echo ""
echo "✅ Build completed!"
echo ""
echo "🌐 Access your application:"
echo "   Web: http://localhost:8080"
echo "   phpMyAdmin: http://localhost:8081"
echo "   API Status: http://localhost:8080/api/status.php"
echo ""
echo "📝 This version uses:"
echo "   - PHP 8.1.0-dev (as requested)"
echo "   - Apache 2.4.41"
echo "   - MySQL 8.0"
echo "   - Ubuntu 22.04 (for PHP 8.1 compatibility)"
echo ""
echo "🔍 To verify PHP version and X-Powered-By header:"
echo "   docker-compose exec web php -v"
echo "   curl -I http://localhost:8080"
echo ""
echo "🎯 The X-Powered-By header should now show: PHP/8.1.0-dev" 