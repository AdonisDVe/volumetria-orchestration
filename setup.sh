#!/bin/bash
echo "🚀 Volumetria Architecture Setup"
echo "================================"
# Clonar repositorios si no existen
if [ ! -d "volumetria-backend" ]; then
    echo "📥 Clonando volumetria-backend..."
    git clone https://github.com/TU-USUARIO/volumetria-backend.git
fi
if [ ! -d "volumetria-middleware" ]; then
    echo "📥 Clonando volumetria-middleware..."
    git clone https://github.com/TU-USUARIO/volumetria-middleware.git
fi
if [ ! -d "volumetria-frontend" ]; then
    echo "📥 Clonando volumetria-frontend..."
    git clone https://github.com/TU-USUARIO/volumetria-frontend.git
fi
echo "✅ Repositorios listos"
echo ""
echo "🐳 Construyendo containers..."
docker-compose build
echo ""
echo "🎉 Setup completo!"
echo "Para iniciar los servicios:"
echo "  docker-compose up -d"
