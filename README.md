# MayaPom.com

Landing page for [MayaPom.com](https://maya-pom-white-lily-production.up.railway.app).

## Tech Stack

- Ruby 3.3.11
- Rails 8.1
- PostgreSQL
- Hosted on [Railway](https://railway.com)

## Setup

```bash
# Install Ruby via rbenv
rbenv install 3.3.11
rbenv local 3.3.11

# Install dependencies
bundle install

# Create and migrate databases
bin/rails db:create db:migrate

# Start the server
bin/dev
```

## Tests

```bash
bin/rails test
```

## Deployment

The app deploys to Railway via Docker (using the included `Dockerfile`).

```bash
# Deploy from local
railway up
```

### Required Environment Variables (Railway)

| Variable | Description |
|---|---|
| `DATABASE_URL` | PostgreSQL connection string (provided by Railway Postgres service) |
| `RAILS_MASTER_KEY` | Value from `config/master.key` (never commit this file) |
| `PORT` | Set to `80` (Thruster reverse proxy) |

### Railway Project

- Project: `maya-pom-white-lily`
- Live URL: https://maya-pom-white-lily-production.up.railway.app
