#!/bin/bash

echo "🔧 Fixing SSL Connection Issue..."
echo ""

echo "The issue is that your browser is trying to connect via HTTPS to an HTTP server."
echo "Here are the solutions:"
echo ""

echo "✅ Solution 1: Use HTTP instead of HTTPS"
echo "   Access your application at: http://localhost:8080 (not https://)"
echo ""

echo "✅ Solution 2: Clear browser cache and try again"
echo "   - Clear browser cache and cookies"
echo "   - Try incognito/private browsing mode"
echo ""

echo "✅ Solution 3: Force HTTP connection"
echo "   Type exactly: http://localhost:8080"
echo ""

echo "✅ Solution 4: Check if containers are running"
docker-compose ps

echo ""
echo "🌐 Your application should be accessible at:"
echo "   Web: http://localhost:8080"
echo "   phpMyAdmin: http://localhost:8081"
echo "   API Status: http://localhost:8080/api/status.php"
echo ""

echo "📝 If you still have issues, try:"
echo "   docker-compose down"
echo "   docker-compose up -d"
echo ""

echo "🔍 To check if the web server is responding:"
echo "   curl -I http://localhost:8080" 