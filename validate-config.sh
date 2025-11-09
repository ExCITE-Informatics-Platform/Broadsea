#!/bin/bash

# Broadsea Configuration Validation Script
# This script validates the configuration without starting Docker containers

echo "=================================================="
echo "Broadsea Configuration Validation"
echo "=================================================="
echo ""

# Color codes
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

ERRORS=0
WARNINGS=0

# Check 1: Required files exist
echo "Check 1: Required files..."
FILES=("docker-compose.yml" ".env" "README.md" "compose/perseus-archive.yml" "PERSEUS.md")
for file in "${FILES[@]}"; do
    if [ -f "$file" ]; then
        echo -e "${GREEN}✓${NC} $file exists"
    else
        echo -e "${RED}✗${NC} $file missing"
        ((ERRORS++))
    fi
done
echo ""

# Check 2: Removed directories are gone
echo "Check 2: Removed service directories..."
REMOVED_DIRS=("openldap" "arachne" "phoebe" "dbt" "open-shiny-server" "posit-connect" "jupyter-notebook")
for dir in "${REMOVED_DIRS[@]}"; do
    if [ ! -d "$dir" ]; then
        echo -e "${GREEN}✓${NC} $dir removed (as expected)"
    else
        echo -e "${YELLOW}⚠${NC} $dir still exists (should be removed)"
        ((WARNINGS++))
    fi
done
echo ""

# Check 3: Essential directories still exist
echo "Check 3: Essential service directories..."
ESSENTIAL_DIRS=("atlas" "webapi" "hades" "achilles" "dqd" "ares" "solr" "omop_vocab" "pgadmin4" "traefik" "content")
for dir in "${ESSENTIAL_DIRS[@]}"; do
    if [ -d "$dir" ]; then
        echo -e "${GREEN}✓${NC} $dir exists"
    else
        echo -e "${RED}✗${NC} $dir missing"
        ((ERRORS++))
    fi
done
echo ""

# Check 4: docker-compose.yml structure
echo "Check 4: docker-compose.yml validation..."

# Check for removed services that shouldn't be there
REMOVED_SERVICES=("broadsea-openldap" "broadsea-arachne" "broadsea-phoebe-load" "broadsea-dbt" "broadsea-open-shiny-server" "broadsea-posit-connect" "broadsea-jupyter-notebook" "perseus-")
for service in "${REMOVED_SERVICES[@]}"; do
    if grep -q "$service" docker-compose.yml; then
        echo -e "${RED}✗${NC} Found removed service '$service' in docker-compose.yml"
        ((ERRORS++))
    fi
done

# Check for essential services
ESSENTIAL_SERVICES=("traefik" "broadsea-content" "broadsea-hades" "ohdsi-webapi" "ohdsi-atlas" "broadsea-atlasdb" "broadsea-pgadmin4")
for service in "${ESSENTIAL_SERVICES[@]}"; do
    if grep -q "$service:" docker-compose.yml; then
        echo -e "${GREEN}✓${NC} Essential service '$service' found"
    else
        echo -e "${RED}✗${NC} Essential service '$service' missing"
        ((ERRORS++))
    fi
done
echo ""

# Check 5: .env file structure
echo "Check 5: .env file validation..."

# Check for removed sections
if grep -q "Section 15: Broadsea Posit Connect" .env; then
    echo -e "${RED}✗${NC} Found removed Posit Connect section in .env"
    ((ERRORS++))
else
    echo -e "${GREEN}✓${NC} Removed sections cleaned up"
fi

# Check for essential sections
if grep -q "Section 13: Post-Processing" .env; then
    echo -e "${GREEN}✓${NC} Post-Processing section found (renumbered correctly)"
else
    echo -e "${RED}✗${NC} Post-Processing section missing or mis-numbered"
    ((ERRORS++))
fi

if grep -q "Section 14: pgAdmin4" .env; then
    echo -e "${GREEN}✓${NC} pgAdmin4 section found (renumbered correctly)"
else
    echo -e "${RED}✗${NC} pgAdmin4 section missing or mis-numbered"
    ((ERRORS++))
fi

# Count environment variables
ENV_COUNT=$(grep -c "^[A-Z_]*=" .env)
echo -e "${GREEN}✓${NC} Found $ENV_COUNT environment variables"
echo ""

# Check 6: Perseus archive
echo "Check 6: Perseus archive validation..."
if [ -f "compose/perseus-archive.yml" ]; then
    PERSEUS_SERVICES=$(grep -c "container_name: perseus-" compose/perseus-archive.yml)
    echo -e "${GREEN}✓${NC} Perseus archive exists with $PERSEUS_SERVICES services"
else
    echo -e "${RED}✗${NC} Perseus archive missing"
    ((ERRORS++))
fi
echo ""

# Check 7: Documentation
echo "Check 7: Documentation validation..."
if grep -q "Minimal Research Platform" README.md; then
    echo -e "${GREEN}✓${NC} README updated with minimal deployment info"
else
    echo -e "${YELLOW}⚠${NC} README might need minimal deployment section"
    ((WARNINGS++))
fi

if [ -f "PERSEUS.md" ]; then
    echo -e "${GREEN}✓${NC} PERSEUS.md documentation created"
else
    echo -e "${YELLOW}⚠${NC} PERSEUS.md missing"
    ((WARNINGS++))
fi
echo ""

# Check 8: Volumes validation
echo "Check 8: Docker volumes validation..."
REMOVED_VOLUMES=("openldap-data" "perseus-shareddb" "perseus-vocabularydb" "perseus-solr" "jupyter-notebook")
for volume in "${REMOVED_VOLUMES[@]}"; do
    if grep -q "  $volume:" docker-compose.yml; then
        echo -e "${RED}✗${NC} Removed volume '$volume' still in docker-compose.yml"
        ((ERRORS++))
    fi
done

ESSENTIAL_VOLUMES=("atlasdb-postgres-data" "rstudio-home-data" "cdm-postprocessing-data" "pgadmin-data")
for volume in "${ESSENTIAL_VOLUMES[@]}"; do
    if grep -q "  $volume:" docker-compose.yml; then
        echo -e "${GREEN}✓${NC} Essential volume '$volume' found"
    else
        echo -e "${RED}✗${NC} Essential volume '$volume' missing"
        ((ERRORS++))
    fi
done
echo ""

# Summary
echo "=================================================="
echo "Validation Summary"
echo "=================================================="
echo ""

if [ $ERRORS -eq 0 ] && [ $WARNINGS -eq 0 ]; then
    echo -e "${GREEN}✓ All checks passed!${NC}"
    echo ""
    echo "Configuration is valid. Ready for deployment testing."
    echo "Run './test-deployment.sh' to test with Docker."
    exit 0
elif [ $ERRORS -eq 0 ]; then
    echo -e "${YELLOW}⚠ Validation completed with $WARNINGS warnings${NC}"
    echo ""
    echo "Configuration is mostly valid but check warnings above."
    exit 0
else
    echo -e "${RED}✗ Validation failed with $ERRORS errors and $WARNINGS warnings${NC}"
    echo ""
    echo "Please fix errors before deploying."
    exit 1
fi
