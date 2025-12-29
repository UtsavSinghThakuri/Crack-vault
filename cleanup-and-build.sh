#!/bin/bash

echo "🧹 Cleaning up Docker resources..."
echo ""

# Stop and remove containers
echo "Stopping containers..."
docker-compose down

# Remove unused containers, networks, and images
echo "Removing unused Docker resources..."
docker system prune -f

# Remove all stopped containers
echo "Removing stopped containers..."
docker container prune -f

# Remove unused images
echo "Removing unused images..."
docker image prune -f

# Remove unused volumes (be careful with this in production)
echo "Removing unused volumes..."
docker volume prune -f

echo ""
echo "✨ Cleanup completed!"
echo ""
echo "🚀 Rebuilding containers..."
echo ""

# Rebuild and start containers
docker-compose up -d --build

echo ""
echo "✅ Build completed!"
echo ""
echo "🌐 Access your application:"
echo "   Web: http://localhost:8080"
echo "   phpMyAdmin: http://localhost:8081"
echo "   API Status: http://localhost:8080/api/status.php"
echo ""
echo "📊 Check container status:"
echo "   docker-compose ps"
echo ""
echo "📝 View logs:"
echo "   docker-compose logs -f" 