
echo "======================================"
echo "🧹 STARTING CLEANUP"
echo "======================================"

# Stop containers
echo "🛑 Stopping containers..."
docker-compose down -v 2>/dev/null || true

# Remove dangling images
echo "🗑️ Removing dangling images..."
docker image prune -f --filter "dangling=true" > /dev/null 2>&1 || true

# Remove orphan volumes
echo "🗑️ Removing orphan volumes..."
docker volume prune -f > /dev/null 2>&1 || true

# Remove unused networks
echo "🗑️ Removing unused networks..."
docker network prune -f > /dev/null 2>&1 || true

echo ""
echo "======================================"
echo "✅ CLEANUP COMPLETED"
echo "======================================"
EOF
chmod +x scripts/cleanup.sh