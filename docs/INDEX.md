# Broadsea OHDSI Platform Documentation Index

Complete guide to OHDSI Broadsea platform documentation.

**Last Updated**: November 2025

---

## Quick Links

### Getting Started
- **[Project README](../README.md)** - Comprehensive project documentation
- **[Quick Start Guide](../QUICKSTART.md)** - Fast deployment (10-15 minutes)
- **[Testing Guide](../TESTING.md)** - Deployment validation and testing

### Core Documentation
- **[README](../README.md)** - Main documentation (deployment, configuration, troubleshooting)
- **[QUICKSTART](../QUICKSTART.md)** - Fast deployment commands
- **[TESTING](../TESTING.md)** - Validation scripts and testing procedures

### Experimental Features
- **[Perseus Documentation](../PERSEUS.md)** - Perseus experimental ETL/CDM services

---

## Documentation by Audience

### For OHDSI Researchers

**Getting Started**:
1. [Project README](../README.md) - Overview of OHDSI Broadsea
2. [Quick Start](../QUICKSTART.md) - Get running in 10 minutes
3. [Configuration](../README.md#configuration) - Connect your OMOP CDM database

**Using the Platform**:
- **Atlas**: Cohort definition and study design (http://127.0.0.1/atlas)
- **HADES**: R-based analytics with OHDSI packages (http://127.0.0.1/hades)
- **Ares**: Data quality and characterization visualization (http://127.0.0.1/ares)
- **Achilles**: Automated data characterization
- **DQD**: Data Quality Dashboard

### For System Administrators

**Deployment**:
- [README Deployment](../README.md#deployment) - Full deployment guide
- [QUICKSTART](../QUICKSTART.md) - Command reference
- [TESTING](../TESTING.md) - Validation procedures

**Infrastructure**:
- Docker Compose orchestration
- Traefik reverse proxy configuration
- PostgreSQL database management
- SOLR vocabulary search setup
- SSL certificate management

**Monitoring**:
- Container health checks
- Log aggregation
- Resource monitoring
- Performance tuning

### For Developers

**Getting Started**:
1. Read [Project README](../README.md)
2. Review [CLAUDE.md](../CLAUDE.md) for critical patterns
3. Check Serena memories for code standards
4. Follow [Testing Guide](../TESTING.md)

**Development Patterns**:
- Docker Compose profile system
- Environment variable configuration
- Service dependency management
- Container security patterns

**Reference**:
- `.env.example` - Complete configuration template
- `compose/` directory - Service-specific configurations
- Serena memory: `code_style_conventions.md`

---

## Documentation by Topic

### Deployment & Configuration

#### Deployment Methods

**[README.md Deployment Section](../README.md#deployment)**:
- Basic deployment (6 containers)
- Minimal research platform (13 containers) - RECOMMENDED
- Perseus experimental (25 containers)
- Custom profile combinations

**[QUICKSTART.md](../QUICKSTART.md)**:
- One-command deployments
- Quick deployment scenarios
- Common profile combinations
- Access URLs and credentials

**[TESTING.md](../TESTING.md)**:
- Pre-deployment validation
- Configuration testing
- Service health verification
- Functional testing procedures

#### Configuration Management

**[README.md Configuration](../README.md#configuration)**:
- `.env` file structure (210+ variables)
- Docker architecture settings
- Atlas GUI configuration
- WebAPI database settings
- Security provider configuration
- CDM data source connections

**`.env.example`** - Complete configuration template

### OHDSI Applications

#### Atlas & WebAPI

**[README.md Atlas Section](../README.md)**:
- Atlas web application overview
- WebAPI REST services
- Data source configuration
- Authentication setup
- Module enablement

**compose/ohdsi-atlas.yml** - Atlas service configuration
**compose/ohdsi-webapi.yml** - WebAPI service configuration

#### HADES R Environment

**[README.md HADES Section](../README.md)**:
- RStudio Server with OHDSI packages
- Default credentials
- Package management
- Database connectivity
- R analytics workflows

**hades/** directory - HADES configuration files

#### Data Quality Tools

**Achilles Data Characterization**:
- Automated CDM characterization
- Profile-based execution
- Results in Ares

**Data Quality Dashboard (DQD)**:
- OHDSI data quality checks
- OMOP CDM compliance validation
- Quality reports in Ares

**Ares Visualization**:
- Interactive Achilles results
- DQD quality reports
- Data source exploration

### Vocabulary Management

**OMOP Vocabulary Loading**:
- Athena vocabulary downloads
- PostgreSQL vocabulary loader
- Vocabulary schema setup

**SOLR Vocabulary Search**:
- Fast concept search
- Vocabulary indexing
- Atlas integration

### Perseus Experimental

**[PERSEUS.md](../PERSEUS.md)**:
- Perseus ecosystem overview (12 services)
- ETL and CDM management tools
- Known issues and limitations
- Alternative approaches
- Resource requirements (~6-8GB additional RAM)

---

## Project Structure

```
Broadsea/
├── README.md                   # Main documentation
├── QUICKSTART.md              # Fast deployment guide
├── TESTING.md                 # Testing procedures
├── PERSEUS.md                 # Perseus documentation
├── CLAUDE.md                  # Claude Code context (NOT committed)
├── .env                       # Configuration (NOT committed)
├── .env.example               # Configuration template
├── docker-compose.yml         # Core orchestration
├── docs/                      # 👈 Public documentation
│   └── INDEX.md              # This file
├── claudedocs/                # Claude session artifacts (NOT committed)
│   └── INDEX.md              # Claude docs index
├── compose/                   # Service-specific compose files
│   ├── ohdsi-atlas.yml       # Atlas configuration
│   ├── ohdsi-webapi.yml      # WebAPI configuration
│   └── perseus-archive.yml   # Perseus services
├── secrets/                   # Docker secrets (NOT committed)
├── atlas/                     # Atlas config files
├── webapi/                    # WebAPI scripts
├── hades/                     # HADES configuration
├── achilles/                  # Achilles config
├── ares/                      # Ares config
├── dqd/                       # DQD configuration
├── solr/                      # SOLR config
├── omop_vocab/                # Vocabulary files
├── atlasdb/                   # PostgreSQL init
└── traefik/                   # Reverse proxy config
```

---

## How to Use This Documentation

### New Researcher Onboarding

1. Read [Project README](../README.md) for OHDSI overview
2. Follow [Quick Start](../QUICKSTART.md) to deploy
3. Access Atlas at http://127.0.0.1/atlas
4. Connect your OMOP CDM database (see Configuration)
5. Explore HADES RStudio at http://127.0.0.1/hades

### Deploying Broadsea

**Quick Deployment** (Recommended):
```bash
# Minimal research platform (13 containers)
docker compose --profile atlas-from-image --profile webapi-from-image \
  --profile cdm-postprocessing --profile solr-vocab-with-import \
  --profile omop-vocab-pg-load --profile pgadmin4 up -d
```

**Configuration**:
1. Copy `.env.example` to `.env`
2. Edit `.env` with your settings
3. Set `DOCKER_ARCH` (linux/amd64 or linux/arm64)
4. Configure CDM data sources (Section 13)
5. Set passwords in `secrets/` directory

**Validation**:
1. Run `./validate-config.sh` (if available)
2. Check `docker compose config`
3. Follow [TESTING.md](../TESTING.md) procedures

### Understanding OHDSI Tools

**Atlas**:
- Browser: http://127.0.0.1/atlas
- Purpose: Cohort definition, study design
- Documentation: See README.md

**WebAPI**:
- Endpoint: http://127.0.0.1/WebAPI
- Purpose: REST services for OHDSI operations
- Info endpoint: http://127.0.0.1/WebAPI/info

**HADES**:
- Browser: http://127.0.0.1/hades
- User: ohdsi
- Password: `cat ./secrets/hades/HADES_PASSWORD`
- Purpose: R analytics with OHDSI packages

**Ares**:
- Browser: http://127.0.0.1/ares
- Purpose: Achilles/DQD visualization

### Troubleshooting

1. Check [README Troubleshooting](../README.md#troubleshooting)
2. Review [TESTING.md](../TESTING.md) validation steps
3. View container logs: `docker compose logs -f`
4. Check OHDSI Forums: https://forums.ohdsi.org/
5. GitHub Issues: https://github.com/OHDSI/Broadsea/issues

---

## Contributing to Documentation

When making changes to the platform:

### Always Update

- **New deployment profile** → README.md, docker-compose.yml comments
- **New configuration variable** → .env.example, README.md
- **New CDM data source** → README.md configuration section
- **Authentication changes** → README.md security section
- **Service addition/removal** → README.md, QUICKSTART.md

### Documentation Standards

- Use Markdown for all docs
- Include code examples with syntax highlighting
- Add comments to docker-compose.yml
- Keep .env.example in sync with .env structure
- Update "Last Updated" dates
- Test all example commands

### Documentation Types

| Type | Location | Committed to Git | Audience |
|------|----------|------------------|----------|
| **Public Docs** | `docs/`, root *.md | ✅ Yes | All users |
| **CLAUDE.md** | Root, subdirs | ❌ No | Claude Code only |
| **Claude Session** | `claudedocs/` | ❌ No | Claude Code only |
| **Code Comments** | Inline | ✅ Yes | Developers |
| **Config Templates** | `.env.example` | ✅ Yes | All users |

---

## External Resources

### OHDSI Community

- **OHDSI Website**: https://ohdsi.org/
- **OHDSI Forums**: https://forums.ohdsi.org/
- **OHDSI GitHub**: https://github.com/OHDSI/
- **Broadsea GitHub**: https://github.com/OHDSI/Broadsea/

### Documentation

- **OMOP CDM**: https://ohdsi.github.io/CommonDataModel/
- **Atlas**: https://github.com/OHDSI/Atlas/wiki
- **WebAPI**: https://github.com/OHDSI/WebAPI/wiki
- **HADES**: https://ohdsi.github.io/Hades/
- **Achilles**: https://github.com/OHDSI/Achilles
- **Data Quality Dashboard**: https://github.com/OHDSI/DataQualityDashboard

### Technologies Used

- **Docker**: https://docs.docker.com/
- **Docker Compose**: https://docs.docker.com/compose/
- **Traefik**: https://doc.traefik.io/traefik/
- **PostgreSQL**: https://www.postgresql.org/docs/
- **Apache SOLR**: https://solr.apache.org/guide/
- **RStudio Server**: https://docs.posit.co/ide/server/

---

## Quick Reference

### Essential Commands

```bash
# Deployment
docker compose --profile atlas-from-image --profile webapi-from-image up -d
docker compose --profile atlas-from-image --profile webapi-from-image \
  --profile cdm-postprocessing --profile solr-vocab-with-import \
  --profile omop-vocab-pg-load --profile pgadmin4 up -d

# Management
docker ps --filter "name=broadsea"
docker compose logs -f
docker compose down
docker compose down -v  # Remove volumes

# Validation
docker compose config
./validate-config.sh
./test-deployment.sh

# Database
docker exec -it broadsea-atlasdb psql -U postgres
```

### Key Configuration Files

- `.env` - Main configuration (NOT committed)
- `.env.example` - Configuration template
- `docker-compose.yml` - Service orchestration
- `compose/*.yml` - Service-specific configs
- `secrets/` - Passwords and secrets (NOT committed)

### Service URLs (Default HTTP on localhost)

- Landing page: http://127.0.0.1
- Atlas: http://127.0.0.1/atlas
- WebAPI: http://127.0.0.1/WebAPI
- HADES (RStudio): http://127.0.0.1/hades
- Ares: http://127.0.0.1/ares
- pgAdmin4: http://127.0.0.1/pgadmin4
- Traefik Dashboard: http://127.0.0.1/dashboard/

---

## Support

For questions or issues:

1. Check documentation (start here!)
2. Review GitHub issues: https://github.com/OHDSI/Broadsea/issues
3. Post in OHDSI Forums: https://forums.ohdsi.org/
4. Consult OMOP CDM documentation
5. Check OHDSI community resources

---

## Documentation Maintenance

### Review Schedule

- **Monthly**: Review all docs for currency
- **Per Release**: Update version numbers and features
- **Per Major Change**: Update affected documentation immediately
- **Before commit**: Ensure .env.example matches .env structure

### Quality Checklist

- ✅ All code examples tested and working
- ✅ Configuration examples current
- ✅ Links valid and not broken
- ✅ Versions and dates updated
- ✅ .env.example matches .env structure
- ✅ No secrets committed

---

**Last Updated**: November 2025
**Documentation Version**: 3.5 (Minimal Deployment)
**Broadsea Version**: 3.5

*Keep documentation current - it's critical for OHDSI research success!*
