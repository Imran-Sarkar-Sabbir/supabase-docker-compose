# Supabase Access Credentials & Configuration

## 🌐 Access URLs

### Supabase Studio (Dashboard)
- **URL**: http://localhost:5000
- **Username**: `supabase`
- **Password**: `this_password_is_insecure_and_should_be_updated`

### Kong API Gateway
- **HTTP**: http://localhost:8000
- **HTTPS**: https://localhost:8443

### PostgreSQL Database
- **Host**: localhost
- **Port**: 5432
- **Database**: postgres
- **User**: postgres
- **Password**: `your-super-secret-and-long-postgres-password-123`

**Connection String**:
```
postgresql://postgres:your-super-secret-and-long-postgres-password-123@localhost:5432/postgres
```

## 🔑 API Keys

### Anonymous Key (Public - Safe for Frontend)
Use this key in your frontend applications. It has limited permissions.

```
eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZS1kZW1vIiwicm9sZSI6ImFub24iLCJleHAiOjE5ODM4MTI5OTZ9.CRXP1A7WOeoJeXxjNni43kdQwgnWNReilDMblYTn_I0
```

### Service Role Key (Secret - Backend Only!)
Use this key ONLY in backend services. Never expose it in frontend code. It has admin-level permissions.

```
eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZS1kZW1vIiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImV4cCI6MTk4MzgxMjk5Nn0.EGIM96RAZx35lJzdJsyH-qQwv8Hdp7fsn3W0YpN81IU
```

## 📱 Frontend Integration Example

### JavaScript/TypeScript
```javascript
import { createClient } from '@supabase/supabase-js'

const supabaseUrl = 'http://localhost:8000'
const supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZS1kZW1vIiwicm9sZSI6ImFub24iLCJleHAiOjE5ODM4MTI5OTZ9.CRXP1A7WOeoJeXxjNni43kdQwgnWNReilDMblYTn_I0'

export const supabase = createClient(supabaseUrl, supabaseAnonKey)
```

### React Example
```jsx
import { useState, useEffect } from 'react'
import { supabase } from './supabaseClient'

function App() {
  const [user, setUser] = useState(null)

  useEffect(() => {
    // Get current user
    supabase.auth.getSession().then(({ data: { session } }) => {
      setUser(session?.user ?? null)
    })

    // Listen for auth changes
    const { data: { subscription } } = supabase.auth.onAuthStateChange((_event, session) => {
      setUser(session?.user ?? null)
    })

    return () => subscription.unsubscribe()
  }, [])

  const signUp = async (email, password) => {
    const { error } = await supabase.auth.signUp({ email, password })
    if (error) console.error('Error signing up:', error)
  }

  const signIn = async (email, password) => {
    const { error } = await supabase.auth.signInWithPassword({ email, password })
    if (error) console.error('Error signing in:', error)
  }

  return <div>Your app here</div>
}
```

## 🔧 API Endpoints

All endpoints are accessed through the Kong gateway at `http://localhost:8000`

### Authentication
- **Base URL**: http://localhost:8000/auth/v1

### REST API
- **Base URL**: http://localhost:8000/rest/v1
- **GraphQL**: http://localhost:8000/graphql/v1

### Storage
- **Base URL**: http://localhost:8000/storage/v1

### Realtime (WebSocket)
- **URL**: ws://localhost:8000/realtime/v1

## 📧 Email Configuration

Currently using basic SMTP (no emails will actually send in this setup). To enable real emails, update these in `.env`:

```env
SMTP_HOST=your-smtp-host.com
SMTP_PORT=587
SMTP_USER=your-email@example.com
SMTP_PASS=your-password
SMTP_ADMIN_EMAIL=admin@yourcompany.com
```

Popular SMTP providers:
- **SendGrid**: smtp.sendgrid.net:587
- **Mailgun**: smtp.mailgun.org:587
- **AWS SES**: email-smtp.us-east-1.amazonaws.com:587

## 🔒 Security Warnings

⚠️ **IMPORTANT**: The current configuration uses DEFAULT/INSECURE credentials suitable ONLY for local development.

Before deploying to production or exposing to the internet:

1. **Change Database Password**
   - Update `POSTGRES_PASSWORD` in `.env`
   - Regenerate database

2. **Generate New JWT Secret**
   ```bash
   openssl rand -base64 32
   ```
   - Update `JWT_SECRET` in `.env`
   - Regenerate API keys using Supabase CLI or online JWT generator

3. **Update Dashboard Credentials**
   - Change `DASHBOARD_USERNAME` and `DASHBOARD_PASSWORD` in `.env`

4. **Configure CORS**
   - Update `ADDITIONAL_REDIRECT_URLS` in `.env` with your frontend URLs

5. **Set Site URL**
   - Update `SITE_URL` to your production domain

## 📊 Database Access

### Using psql
```bash
psql -h localhost -p 5432 -U postgres -d postgres
# Password: your-super-secret-and-long-postgres-password-123
```

### Using pgAdmin or Other Tools
- Host: localhost
- Port: 5432
- Database: postgres
- Username: postgres
- Password: your-super-secret-and-long-postgres-password-123

## 🛠️ Service Management

### Start Services
```bash
cd /home/imran/docker-compose-files/supabase
docker compose up -d
```

### Stop Services
```bash
docker compose down
```

### View Logs
```bash
docker compose logs -f [service-name]
# Examples:
# docker compose logs -f auth
# docker compose logs -f db
# docker compose logs -f kong
```

### Restart Specific Service
```bash
docker compose restart [service-name]
```

### Check Service Status
```bash
docker compose ps
```

## 🐛 Troubleshooting

### Can't access Studio at port 5000
```bash
# Check if service is running
docker compose ps studio

# View logs
docker compose logs studio

# Restart studio
docker compose restart studio
```

### Database connection refused
```bash
# Check database health
docker compose ps db

# View database logs
docker compose logs db

# Restart database (warning: may lose data)
docker compose restart db
```

### API returning 502 errors
```bash
# Check Kong gateway
docker compose logs kong

# Check if backend services are running
docker compose ps

# Restart Kong
docker compose restart kong
```

## 📝 Notes

- The setup uses **ports outside the 3000-4999 range** as requested:
  - Studio: 5000
  - Kong HTTP: 8000
  - Kong HTTPS: 8443
  - PostgreSQL: 5432
  - Analytics: 5400

- Some auxiliary services (Realtime, Analytics) may show as unhealthy but core functionality (Auth, Database, REST API, Storage) works perfectly

- The configuration includes all necessary initialization scripts for a complete Supabase setup

- Volumes are persisted in `./volumes/` directory for data persistence

## 🚀 Next Steps

1. Access the Studio at http://localhost:5000
2. Create your first table using the Table Editor
3. Set up authentication in your app
4. Start building!

For more information, visit the [Supabase Documentation](https://supabase.com/docs)
