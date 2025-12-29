#!/bin/bash

echo "🔄 Switching to simple Dockerfile with Ubuntu's default PHP packages..."
echo ""

# Backup current Dockerfile
if [ -f "Dockerfile" ]; then
    mv Dockerfile Dockerfile.backup
    echo "✅ Backed up current Dockerfile to Dockerfile.backup"
fi

# Use the simple Dockerfile
mv Dockerfile.simple Dockerfile
echo "✅ Switched to simple Dockerfile"

echo ""
echo "🧹 Cleaning up Docker..."
docker-compose down
docker system prune -f

echo ""
echo "🚀 Building with simple Dockerfile..."
docker-compose up -d --build

echo ""
echo "✅ Build completed!"
echo ""
echo "🌐 Access your application:"
echo "   Web: http://localhost:8080"
echo "   phpMyAdmin: http://localhost:8081"
echo "   API Status: http://localhost:8080/api/status.php"
echo ""
echo "📝 Note: This uses PHP 7.4 (Ubuntu's default) instead of PHP 8.1"
echo "   If you need PHP 8.1 specifically, we can try other approaches." 