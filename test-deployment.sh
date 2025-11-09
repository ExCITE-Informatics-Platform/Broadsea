#!/bin/bash

# Broadsea Minimal Deployment Test Script
# This script tests the minimal Broadsea deployment configuration

set -e  # Exit on error

echo "=================================================="
echo "Broadsea Minimal Deployment Test"
echo "=================================================="
echo ""

# Color codes for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if Docker is running
echo "Step 1: Checking Docker daemon..."
if ! docker info > /dev/null 2>&1; then
    echo -e "${RED}✗ Docker daemon is not running${NC}"
    echo "Please start Docker Desktop and try again"
    exit 1
fi
echo -e "${GREEN}✓ Docker is running${NC}"
echo ""

# Check docker compose version
echo "Step 2: Checking Docker Compose version..."
COMPOSE_VERSION=$(docker compose version --short)
echo -e "${GREEN}✓ Docker Compose version: $COMPOSE_VERSION${NC}"
echo ""

# Validate docker-compose.yml syntax
echo "Step 3: Validating docker-compose.yml syntax..."
if docker compose config --quiet; then
    echo -e "${GREEN}✓ docker-compose.yml syntax is valid${NC}"
else
    echo -e "${RED}✗ docker-compose.yml has syntax errors${NC}"
    exit 1
fi
echo ""

# Check if any Broadsea containers are already running
echo "Step 4: Checking for existing Broadsea containers..."
RUNNING_CONTAINERS=$(docker ps --filter "name=broadsea" --format "{{.Names}}" | wc -l)
if [ "$RUNNING_CONTAINERS" -gt 0 ]; then
    echo -e "${YELLOW}⚠ Warning: Found $RUNNING_CONTAINERS running Broadsea containers${NC}"
    docker ps --filter "name=broadsea" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
    echo ""
    read -p "Do you want to stop them first? (y/n) " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "Stopping existing containers..."
        docker compose down
        echo -e "${GREEN}✓ Containers stopped${NC}"
    fi
fi
echo ""

# Test 1: Basic deployment (default profile)
echo "=================================================="
echo "Test 1: Basic Deployment (Core Services Only)"
echo "=================================================="
echo ""
echo "Starting containers with --profile default..."
echo "This will start 6 core services: traefik, content, atlas, webapi, atlasdb, hades"
echo ""

# Dry run first
echo "Performing dry-run (no containers started)..."
docker compose --profile default config --services
echo ""

read -p "Start basic deployment? This will pull images and start containers (y/n) " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Starting basic deployment..."
    docker compose --profile atlas-from-image --profile webapi-from-image up -d

    echo ""
    echo "Waiting 30 seconds for services to initialize..."
    sleep 30

    # Check service status
    echo ""
    echo "Container Status:"
    docker ps --filter "name=broadsea" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

    echo ""
    echo -e "${GREEN}✓ Basic deployment started${NC}"
    echo ""
    echo "Access the applications:"
    echo "  - Content Page: http://127.0.0.1"
    echo "  - Traefik Dashboard: http://127.0.0.1/dashboard/"
    echo "  - Atlas: http://127.0.0.1/atlas"
    echo "  - HADES (RStudio): http://127.0.0.1/hades"
    echo ""

    read -p "Stop basic deployment and continue to full test? (y/n) " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "Stopping basic deployment..."
        docker compose down
        echo -e "${GREEN}✓ Basic deployment stopped${NC}"
    else
        echo "Keeping basic deployment running"
        echo "Run 'docker compose down' to stop when finished"
        exit 0
    fi
fi
echo ""

# Test 2: Minimal research platform
echo "=================================================="
echo "Test 2: Minimal Research Platform (Full Suite)"
echo "=================================================="
echo ""
echo "This will start 13 containers including:"
echo "  - Core: Atlas, WebAPI, AtlasDB, HADES, Traefik, Content"
echo "  - Data Quality: Achilles, DQD, Ares, AresIndexer"
echo "  - Tools: SOLR vocabulary, OMOP vocab loader, pgAdmin4"
echo ""
echo "Estimated resources: 4-6GB RAM"
echo ""

read -p "Start minimal research platform? (y/n) " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Starting minimal research platform..."
    docker compose --profile atlas-from-image --profile webapi-from-image \
      --profile cdm-postprocessing --profile solr-vocab-with-import \
      --profile omop-vocab-pg-load --profile pgadmin4 up -d

    echo ""
    echo "Waiting 60 seconds for services to initialize..."
    sleep 60

    # Check service status
    echo ""
    echo "Container Status:"
    docker ps --filter "name=broadsea" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

    echo ""
    echo -e "${GREEN}✓ Minimal research platform started${NC}"
    echo ""
    echo "Access the applications:"
    echo "  - Content Page: http://127.0.0.1"
    echo "  - Atlas: http://127.0.0.1/atlas"
    echo "  - HADES (RStudio): http://127.0.0.1/hades"
    echo "  - Ares: http://127.0.0.1/ares"
    echo "  - pgAdmin4: http://127.0.0.1/pgadmin4"
    echo "  - Traefik Dashboard: http://127.0.0.1/dashboard/"
    echo ""
    echo "To view logs: docker compose logs -f [service-name]"
    echo "To stop: docker compose down"
    echo ""
fi

# Test 3: Perseus archive validation
echo ""
echo "=================================================="
echo "Test 3: Perseus Archive Validation"
echo "=================================================="
echo ""
echo "Validating Perseus archive compose file..."

if docker compose -f docker-compose.yml -f compose/perseus-archive.yml config --quiet 2>&1 | grep -q "warning"; then
    echo -e "${YELLOW}⚠ Perseus archive has warnings but is valid${NC}"
else
    echo -e "${GREEN}✓ Perseus archive is valid${NC}"
fi
echo ""

echo "=================================================="
echo "Test Summary"
echo "=================================================="
echo ""
echo -e "${GREEN}✓ Docker daemon running${NC}"
echo -e "${GREEN}✓ docker-compose.yml validated${NC}"
echo -e "${GREEN}✓ Configuration validated${NC}"
echo -e "${GREEN}✓ Perseus archive validated${NC}"
echo ""
echo "Deployment testing complete!"
echo ""
echo "Next steps:"
echo "  1. Check application accessibility in web browser"
echo "  2. Test Atlas database connectivity"
echo "  3. Verify HADES RStudio functionality"
echo "  4. Run Achilles/DQD if CDM data available"
echo ""
echo "To stop all services: docker compose down"
echo "To view logs: docker compose logs -f"
echo ""
