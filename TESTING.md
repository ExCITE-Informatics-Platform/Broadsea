# Broadsea Minimal Deployment - Testing Guide

## Configuration Status: ✅ VALIDATED

All configuration files have been validated and are ready for deployment testing.

## Pre-Flight Checklist

- ✅ docker-compose.yml syntax validated
- ✅ .env file configured (210 variables)
- ✅ 7 service directories removed
- ✅ Perseus services archived (14 services in compose/perseus-archive.yml)
- ✅ Documentation updated (README.md, PERSEUS.md, CHANGES_MINIMAL_DEPLOYMENT.md)
- ✅ Test scripts created

## Testing Scripts

Two test scripts have been created:

### 1. validate-config.sh
Validates configuration without starting Docker:
```bash
./validate-config.sh
```

**What it checks:**
- Required files exist
- Removed directories are gone
- Essential services configured
- .env structure correct
- Perseus archive valid

### 2. test-deployment.sh
Interactive deployment testing with Docker:
```bash
./test-deployment.sh
```

**What it does:**
- Checks Docker daemon status
- Validates compose files
- Offers guided deployment testing
- Tests both basic and full deployments
- Provides access URLs

## Manual Testing Steps

### Step 1: Start Docker Desktop

Make sure Docker Desktop is running before testing.

### Step 2: Basic Deployment Test

Test core services only (6 containers, ~2-3GB RAM):

```bash
docker compose --profile atlas-from-image --profile webapi-from-image up -d
```

**Expected containers:**
- traefik
- broadsea-content
- ohdsi-atlas-from-image
- ohdsi-webapi-from-image
- broadsea-atlasdb
- broadsea-hades

**Check status:**
```bash
docker ps --filter "name=broadsea"
```

**Access applications:**
- Content Page: http://127.0.0.1
- Atlas: http://127.0.0.1/atlas
- HADES (RStudio): http://127.0.0.1/hades
  - User: ohdsi
  - Password: in `./secrets/hades/HADES_PASSWORD`

### Step 3: Minimal Research Platform Test

Test full deployment (13 containers, ~4-6GB RAM):

```bash
# Stop basic deployment first
docker compose down

# Start full deployment
docker compose --profile atlas-from-image --profile webapi-from-image \
  --profile cdm-postprocessing --profile solr-vocab-with-import \
  --profile omop-vocab-pg-load --profile pgadmin4 up -d
```

**Expected containers:**
- All basic deployment containers (6)
- broadsea-run-achilles
- broadsea-run-dqd
- broadsea-ares
- broadsea-run-aresindexer-after
- broadsea-solr-vocab
- broadsea-pgadmin4
- Additional utility containers

**Access additional applications:**
- Ares: http://127.0.0.1/ares
- pgAdmin4: http://127.0.0.1/pgadmin4
  - Email: user@domain.com (from .env Section 14)
  - Password: in `./secrets/pgadmin4/PGADMIN_DEFAULT_PASSWORD`
- Traefik Dashboard: http://127.0.0.1/dashboard/

### Step 4: Verify Services

**Check all containers are healthy:**
```bash
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
```

**View logs for any service:**
```bash
docker compose logs -f [service-name]

# Examples:
docker compose logs -f ohdsi-atlas-from-image
docker compose logs -f broadsea-hades
docker compose logs -f broadsea-solr-vocab
```

**Check resource usage:**
```bash
docker stats
```

### Step 5: Functional Testing

1. **Atlas**:
   - Open http://127.0.0.1/atlas
   - Check if interface loads
   - Verify database connectivity (should see data sources)

2. **HADES (RStudio)**:
   - Open http://127.0.0.1/hades
   - Login with ohdsi/password
   - Run: `library(DatabaseConnector)` to verify packages

3. **Ares**:
   - Open http://127.0.0.1/ares
   - Check if visualization interface loads

4. **pgAdmin4**:
   - Open http://127.0.0.1/pgadmin4
   - Login with credentials
   - Connect to broadsea-atlasdb (host: broadsea-atlasdb, port: 5432)

5. **SOLR Vocabulary**:
   - In Atlas, try searching for a concept
   - Should see fast vocabulary search results

### Step 6: Stop Services

When testing is complete:

```bash
docker compose down
```

To also remove volumes (clean slate):
```bash
docker compose down -v
```

## Optional: Perseus Testing

To test Perseus services (archived):

```bash
docker compose -f docker-compose.yml -f compose/perseus-archive.yml \
  --profile perseus up -d
```

**Warning**: This adds 12 more containers and ~6-8GB RAM. See PERSEUS.md for details.

## Troubleshooting

### Containers not starting
```bash
# Check logs
docker compose logs -f

# Restart specific service
docker compose restart [service-name]
```

### Port conflicts
```bash
# Check what's using port 80
lsof -i :80

# Change BROADSEA_HOST in .env if needed
```

### Out of memory
```bash
# Check Docker Desktop resource limits
# Docker Desktop → Settings → Resources
# Increase Memory allocation to at least 6GB
```

### Database connection issues
```bash
# Check if atlasdb is healthy
docker ps --filter "name=atlasdb"

# View database logs
docker compose logs -f broadsea-atlasdb

# Verify postgres is ready
docker exec broadsea-atlasdb pg_isready
```

### WebAPI startup issues
```bash
# WebAPI takes ~30-60 seconds to fully start
docker compose logs -f ohdsi-webapi-from-image

# Look for "Started WebAPIApplication"
```

## Success Criteria

✅ **Basic Deployment Success**:
- 6 containers running
- Atlas UI loads at http://127.0.0.1/atlas
- HADES (RStudio) accessible
- No error logs in containers

✅ **Full Deployment Success**:
- 13 containers running
- All web interfaces accessible
- pgAdmin4 can connect to database
- Achilles/DQD containers complete successfully
- Ares visualization displays
- SOLR vocabulary search works in Atlas

## Next Steps After Testing

1. **Customize Configuration**:
   - Update .env with your settings
   - Configure CDM database connections (Section 13)
   - Set up vocabulary files (if using OMOP vocab loader)

2. **Production Setup**:
   - Configure SSL certificates (see README SSL section)
   - Set up proper authentication (LDAP/AD/OAuth)
   - Configure backups for volumes
   - Set resource limits for containers

3. **Data Loading**:
   - Load OMOP vocabularies
   - Connect CDM database
   - Run Achilles for data characterization
   - Run DQD for quality validation

## Support

For issues during testing:

1. Check logs: `docker compose logs -f`
2. Review README.md for configuration details
3. See CHANGES_MINIMAL_DEPLOYMENT.md for what was changed
4. Check PERSEUS.md if enabling Perseus
5. OHDSI Forums: https://forums.ohdsi.org/
6. OHDSI GitHub: https://github.com/OHDSI/Broadsea/issues

## Test Results Template

Document your test results:

```
Date: ___________
Tester: ___________

Basic Deployment:
[ ] All containers started successfully
[ ] Atlas UI accessible
[ ] HADES (RStudio) accessible
[ ] No critical errors in logs

Full Deployment:
[ ] All containers started successfully
[ ] All web interfaces accessible
[ ] Database connectivity verified
[ ] Achilles completed successfully
[ ] DQD completed successfully
[ ] Ares visualization working
[ ] SOLR vocabulary search working
[ ] pgAdmin4 database connection working

Resource Usage:
RAM: _____ GB
CPU: _____ %
Containers: _____ running

Issues Found:
_________________________________
_________________________________
_________________________________

Notes:
_________________________________
_________________________________
_________________________________
```
