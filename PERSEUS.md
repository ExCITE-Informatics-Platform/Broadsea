# Perseus Experimental Services

## Overview

Perseus is an experimental OHDSI ETL and CDM management platform that has been **archived** from the main Broadsea deployment. The Perseus services provide overlapping functionality with core OHDSI tools and are not guaranteed to work in all configurations.

## Status: Archived

As of Broadsea 3.5, Perseus services have been moved to `compose/perseus-archive.yml` to create a more focused, minimal deployment. Perseus can be re-enabled if needed for specific use cases.

## Perseus Components

The Perseus ecosystem includes 12 services:

### Core Infrastructure
- **perseus-shareddb** - PostgreSQL shared database
- **perseus-files-manager** - File management service
- **perseus-user** - User management and authentication

### ETL & Vocabulary
- **perseus-vocabularydb** - OMOP vocabulary database
- **perseus-cdm-builder** - CDM building tool
- **perseus-solr** - SOLR search engine (overlaps with broadsea-solr-vocab)
- **perseus-athena** - Athena vocabulary service
- **perseus-usagi** - USAGI concept mapping tool
- **perseus-white-rabbit** - White Rabbit scan tool

### Analysis & Quality
- **perseus-r-serve** - R service backend
- **perseus-data-quality-dashboard** - DQD service (overlaps with broadsea-run-dqd)
- **perseus-swagger** - API documentation

### UI
- **perseus-frontend** - Perseus web interface
- **perseus-backend** - Perseus application backend

## Configuration Requirements

Perseus requires additional configuration in the .env file (removed from main config):

```bash
PERSEUS_SMTP_SERVER=
PERSEUS_SMTP_PORT=
PERSEUS_SMTP_EMAIL=
PERSEUS_SMTP_USER=
PERSEUS_SMTP_PWD=
PERSEUS_TOKEN_SECRET_KEY=Perseus-Arcad!a
PERSEUS_EMAIL_SECRET_KEY=8cmuh4t5xTtR1EHaojWL0aqCR3vZ48PZF5AYkTe0iqo=
PERSEUS_VOCAB_FILES_PATH="./omop_vocab/files"
```

## Enabling Perseus

To enable Perseus services, add the perseus archive compose file to your deployment:

### Full Perseus Stack

```bash
docker compose -f docker-compose.yml -f compose/perseus-archive.yml \
  --profile perseus up -d
```

### Individual Perseus Services

```bash
# Enable specific Perseus components
docker compose -f docker-compose.yml -f compose/perseus-archive.yml \
  --profile perseus-frontend \
  --profile perseus-backend \
  --profile perseus-shareddb up -d
```

## Available Profiles

- `perseus` - Full Perseus stack (all 12 services)
- `perseus-shareddb` - PostgreSQL database
- `perseus-files-manager` - File management
- `perseus-user` - User management
- `perseus-backend` - Backend API
- `perseus-frontend` - Web UI
- `perseus-vocabularydb` - Vocabulary database
- `perseus-cdm-builder` - CDM builder tool
- `perseus-solr` - SOLR search
- `perseus-athena` - Athena vocabulary
- `perseus-usagi` - USAGI mapping
- `perseus-r-serve` - R backend
- `perseus-dqd` - Data quality dashboard
- `perseus-swagger` - API docs
- `perseus-white-rabbit` - White Rabbit scan

## Resource Requirements

Running the full Perseus stack requires significant resources:

- **RAM**: ~6-8GB additional (on top of core Broadsea)
- **Disk**: ~5GB for volumes
- **Containers**: 12 additional containers

## Known Issues

⚠️ **Perseus is experimental and may have issues:**

1. **Overlap with core OHDSI services**:
   - Perseus SOLR duplicates broadsea-solr-vocab functionality
   - Perseus DQD duplicates broadsea-run-dqd functionality
   - May cause port conflicts or resource contention

2. **Configuration complexity**:
   - Requires SMTP configuration for user management
   - Requires vocabulary files to be pre-downloaded
   - Multiple interdependent services

3. **Limited testing**:
   - Not guaranteed to work with latest OHDSI tooling
   - May have version incompatibilities
   - Limited community support

## Alternative Approaches

Before enabling Perseus, consider these alternatives:

### For ETL Design
- **DBT**: More mature, better documented (was removed but can be restored)
- **SQL Workbench**: Direct database approach
- **Custom ETL scripts**: Using R or Python with DatabaseConnector

### For Vocabulary Management
- **broadsea-omop-vocab-load**: Built-in vocabulary loader
- **broadsea-solr-vocab**: Fast vocabulary search (already included)

### For Data Quality
- **broadsea-run-dqd**: Built-in DQD runner
- **broadsea-run-achilles**: Data characterization
- **broadsea-ares**: Visualization of DQD/Achilles results

### For CDM Management
- **HADES packages**: Direct R-based CDM operations
- **Atlas**: Web-based cohort and analysis management
- **Custom SQL**: Direct database management via pgAdmin4

## Perseus Documentation

For more information about Perseus:

- [Perseus GitHub Repository](https://github.com/OHDSI/Perseus)
- [Perseus User Guide](https://github.com/OHDSI/Perseus/wiki)

## Restoring Deleted Services

If you need services that were removed from the main deployment (OpenLDAP, DBT, Shiny servers, etc.), you can restore them from git history:

```bash
# View git history for a specific service directory
git log -- dbt/

# Restore a deleted directory from a specific commit
git checkout <commit-hash> -- dbt/

# Restore the service definition from docker-compose.yml
git show <commit-hash>:docker-compose.yml | grep -A 20 "broadsea-dbt"
```

## Support

Perseus is experimental and community-supported. For issues:

1. Check the [Perseus GitHub Issues](https://github.com/OHDSI/Perseus/issues)
2. Post in [OHDSI Forums](https://forums.ohdsi.org/) with "Perseus" tag
3. Review the Perseus wiki documentation

**Note**: The Broadsea maintainers provide limited support for Perseus as it is experimental and not part of the core deployment.
