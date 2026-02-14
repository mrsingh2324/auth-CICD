# Auth Service (Learning Grade)

Simple Node.js auth API using Express, JWT, and bcrypt, with Docker, Kubernetes, GitHub Actions, and Harness YAML included.

## Project Structure

```text
.
├── src/
│   ├── middleware/auth.js
│   ├── routes/auth.js
│   └── app.js
├── .github/workflows/docker-build.yml
├── k8s/
│   ├── deployment.yaml
│   └── service.yaml
├── harness/
│   ├── service.yaml
│   └── pipeline.yaml
├── Dockerfile
├── .dockerignore
├── package.json
└── README.md
```

## Prerequisites

- Node.js 18+
- npm
- Docker (optional)
- Kubernetes + Harness account (optional)

## Run Locally

```bash
npm install
npm start
```

App runs on `http://localhost:3000` by default.

Optional env vars:

- `PORT` (default: `3000`)
- `JWT_SECRET` (default fallback exists in code for learning use)

## API Endpoints

Base path: `/api`

1. `POST /api/register`
2. `POST /api/login`
3. `GET /api/profile` (requires `Authorization: Bearer <token>`)
4. `GET /health`

### Quick curl flow

```bash
# Register
curl -X POST http://localhost:3000/api/register \
  -H "Content-Type: application/json" \
  -d '{"email":"user@example.com","password":"pass123"}'

# Login (copy token from response)
curl -X POST http://localhost:3000/api/login \
  -H "Content-Type: application/json" \
  -d '{"email":"user@example.com","password":"pass123"}'

# Profile
curl http://localhost:3000/api/profile \
  -H "Authorization: Bearer <token>"
```

## Docker

```bash
docker build -t auth-api:local .
docker run --rm -p 3000:3000 auth-api:local
```

## GitHub Actions

Workflow file: `.github/workflows/docker-build.yml`

On push to `main`, it builds and pushes:

- `${{ secrets.DOCKERHUB_USERNAME }}/auth-api:${{ github.sha }}`

Required repo secrets:

- `DOCKERHUB_USERNAME`
- `DOCKERHUB_TOKEN`

## Kubernetes

Manifests are in `k8s/`:

- `deployment.yaml`
- `service.yaml`

`deployment.yaml` image uses Harness-style placeholders:

- `<+artifacts.primary.image>:<+artifacts.primary.tag>`

## Harness

Harness config files:

- `harness/service.yaml`
- `harness/pipeline.yaml`

`harness/pipeline.yaml` is set to runtime input for repo:

- `repo: <+input>`

