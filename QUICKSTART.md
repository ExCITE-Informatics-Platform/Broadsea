# Broadsea Minimal Deployment - Quick Start

## 🚀 In 3 Commands

```bash
# 1. Ensure Docker Desktop is running

# 2. Start minimal research platform
docker compose --profile atlas-from-image --profile webapi-from-image \
  --profile cdm-postprocessing --profile solr-vocab-with-import \
  --profile omop-vocab-pg-load --profile pgadmin4 up -d

# 3. Access applications
open http://127.0.0.1
```

## 📦 What You Get

**13 containers, ~4-6GB RAM:**

| Service | URL | Purpose |
|---------|-----|---------|
| **Content** | http://127.0.0.1 | Landing page with links |
| **Atlas** | http://127.0.0.1/atlas | OHDSI web UI for cohorts & analysis |
| **HADES** | http://127.0.0.1/hades | RStudio with OHDSI R packages |
| **Ares** | http://127.0.0.1/ares | Data characterization visualization |
| **pgAdmin4** | http://127.0.0.1/pgadmin4 | PostgreSQL database management |
| **Traefik** | http://127.0.0.1/dashboard/ | Reverse proxy dashboard |

## 🔑 Default Credentials

**HADES (RStudio):**
- User: `ohdsi`
- Password: See `./secrets/hades/HADES_PASSWORD`

**pgAdmin4:**
- Email: `user@domain.com` (from .env Section 14)
- Password: See `./secrets/pgadmin4/PGADMIN_DEFAULT_PASSWORD`

**AtlasDB (PostgreSQL):**
- Host: `broadsea-atlasdb`
- Port: `5432`
- User: `postgres`
- Password: `mypass`
- Database: `postgres`

## 🛠️ Common Commands

```bash
# Start services
docker compose --profile atlas-from-image --profile webapi-from-image \
  --profile cdm-postprocessing --profile solr-vocab-with-import \
  --profile omop-vocab-pg-load --profile pgadmin4 up -d

# Check status
docker ps --filter "name=broadsea"

# View logs (all services)
docker compose logs -f

# View logs (specific service)
docker compose logs -f ohdsi-atlas-from-image
docker compose logs -f broadsea-hades

# Restart a service
docker compose restart ohdsi-atlas-from-image

# Stop all services
docker compose down

# Stop and remove volumes (clean slate)
docker compose down -v

# Update images and restart
docker compose pull
docker compose up -d
```

## 🎯 Deployment Options

### Basic (Core Only)
6 containers, 2-3GB RAM
```bash
docker compose --profile atlas-from-image --profile webapi-from-image up -d
```

### Minimal Research Platform (Recommended)
13 containers, 4-6GB RAM
```bash
docker compose --profile atlas-from-image --profile webapi-from-image \
  --profile cdm-postprocessing --profile solr-vocab-with-import \
  --profile omop-vocab-pg-load --profile pgadmin4 up -d
```

### With Perseus (Experimental)
25+ containers, 10-15GB RAM
```bash
docker compose -f docker-compose.yml -f compose/perseus-archive.yml \
  --profile atlas-from-image --profile webapi-from-image \
  --profile perseus up -d
```

## 📚 Documentation

- **README.md** - Full documentation
- **TESTING.md** - Detailed testing guide
- **PERSEUS.md** - Perseus archive info
- **CHANGES_MINIMAL_DEPLOYMENT.md** - What was changed

## 🧪 Testing

Run automated tests:
```bash
./test-deployment.sh
```

Validate configuration:
```bash
./validate-config.sh
```

## 🔧 Troubleshooting

### Services won't start
```bash
# Check logs for errors
docker compose logs -f

# Verify Docker has enough resources
# Docker Desktop → Settings → Resources → Memory: 6GB+
```

### Port 80 already in use
```bash
# Find what's using port 80
lsof -i :80

# Or change BROADSEA_HOST in .env to use different port
```

### WebAPI connection error in Atlas
```bash
# Wait 60 seconds - WebAPI takes time to start
# Then check logs:
docker compose logs -f ohdsi-webapi-from-image

# Look for "Started WebAPIApplication"
```

### Database connection issues
```bash
# Check if database is ready
docker exec broadsea-atlasdb pg_isready

# Restart database
docker compose restart broadsea-atlasdb
```

## 📊 Resource Requirements

**Minimum:**
- Docker Desktop installed
- 6GB RAM available
- 10GB disk space
- Chromium-based browser (Chrome, Edge)

**Recommended:**
- 8GB+ RAM available
- 20GB disk space
- SSD for better performance

## 🎓 What's Included

### Core OHDSI Stack
- ✅ Atlas (web UI for cohort studies)
- ✅ WebAPI (REST backend for Atlas)
- ✅ HADES (RStudio with all OHDSI R packages)
- ✅ AtlasDB (PostgreSQL database)

### Data Quality Tools
- ✅ Achilles (data characterization)
- ✅ DQD (Data Quality Dashboard)
- ✅ Ares (visualization of Achilles/DQD results)

### Support Tools
- ✅ SOLR vocabulary (fast concept search)
- ✅ OMOP vocab loader (vocabulary setup)
- ✅ pgAdmin4 (database management)
- ✅ Traefik (reverse proxy with routing)

### Archived (Optional)
- 📦 Perseus (12 services) - see PERSEUS.md
- 📦 Removed services - see CHANGES_MINIMAL_DEPLOYMENT.md

## 🚫 What's NOT Included

Services removed for minimal deployment:
- ❌ OpenLDAP (use production LDAP instead)
- ❌ Arachne (specialized execution engine)
- ❌ Phoebe (concept recommendations)
- ❌ DBT (ETL tool - restore if needed)
- ❌ Shiny servers (open-source & commercial)
- ❌ Jupyter Notebook (not needed for R workflow)

These can be restored from git history if needed.

## 💡 Next Steps

1. **Verify Setup**: Access http://127.0.0.1 and check all links work
2. **Configure CDM**: Edit .env Section 13 with your CDM database details
3. **Load Vocabularies**: Run OMOP vocab loader with your vocab files
4. **Run Quality Checks**: Execute Achilles and DQD against your CDM
5. **Start Analysis**: Use Atlas and HADES for cohort studies

## 📞 Support

- OHDSI Forums: https://forums.ohdsi.org/
- Broadsea Issues: https://github.com/OHDSI/Broadsea/issues
- OHDSI Documentation: https://ohdsi.github.io/

---

**Version**: Broadsea 3.5 Minimal Deployment
**Last Updated**: 2025-11-04
**Configuration**: Research Analysis Platform
