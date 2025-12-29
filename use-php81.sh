#!/bin/bash

echo "🔄 Switching to PHP 8.1.0-dev Dockerfile..."
echo ""

# Backup current Dockerfile
if [ -f "Dockerfile" ]; then
    mv Dockerfile Dockerfile.backup
    echo "✅ Backed up current Dockerfile to Dockerfile.backup"
fi

# Use the PHP 8.1 Dockerfile
mv Dockerfile.php81 Dockerfile
echo "✅ Switched to PHP 8.1 Dockerfile"

echo ""
echo "🧹 Cleaning up Docker..."
docker-compose down
docker system prune -f

echo ""
echo "🚀 Building with PHP 8.1.0-dev..."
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
echo ""
echo "🔍 To verify PHP version, check:"
echo "   docker-compose exec web php -v" 