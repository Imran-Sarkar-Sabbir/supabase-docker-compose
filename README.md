# Supabase Docker Compose Setup

This is a simplified but fully functional Supabase setup for local development.

## Services Included

- **Studio**: Web UI for managing your Supabase project (Port 5000)
- **Kong**: API Gateway (Ports 8000, 8443)
- **Auth**: GoTrue authentication service
- **REST**: PostgREST API server
- **Realtime**: Real-time database changes
- **Storage**: S3-compatible object storage
- **Database**: PostgreSQL 15
- **Meta**: Database management API

## Quick Start

```bash
# Start all services
docker compose up -d

# Check status
docker compose ps

# View logs
docker compose logs -f

# Stop all services
docker compose down

# Stop and remove volumes (fresh start)
docker compose down -v
```

## Access URLs

- **Supabase Studio**: http://localhost:5000
  - Username: `supabase`
  - Password: `this_password_is_insecure_and_should_be_updated`

- **API Gateway**: http://localhost:8000
- **PostgreSQL**: localhost:5432
  - Database: `postgres`
  - User: `postgres`
  - Password: See `.env` file

## API Keys

Check the `.env` file for:
- `ANON_KEY`: Use this in your frontend applications
- `SERVICE_ROLE_KEY`: Use this for backend/admin operations (keep secret!)

## Environment Variables

All configuration is in the `.env` file. Key settings:

- `POSTGRES_PASSWORD`: Database password
- `JWT_SECRET`: Secret for JWT token generation
- `SITE_URL`: Your application URL for redirects
- `SMTP_*`: Email configuration (currently using mock)

## Security Notes

The default credentials are INSECURE and meant for local development only. Before deploying to production:

1. Change all passwords in `.env`
2. Generate new JWT secrets
3. Configure proper SMTP settings
4. Update dashboard credentials
5. Set proper CORS and redirect URLs

## Troubleshooting

### Services won't start
```bash
# Check logs
docker compose logs

# Restart specific service
docker compose restart [service-name]
```

### Database connection issues
```bash
# Check if database is healthy
docker compose ps db

# View database logs
docker compose logs db
```

### Reset everything
```bash
docker compose down -v
docker compose up -d
```

## Port Reference

- 5000: Studio Web UI
- 8000: Kong API Gateway (HTTP)
- 8443: Kong API Gateway (HTTPS)
- 5432: PostgreSQL Database
