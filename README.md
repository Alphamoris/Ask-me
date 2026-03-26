# Learning Analytics Explorer

A natural-language-powered analytics tool for universities, built on **AlloyDB AI** + **FastAPI** and deployed on **Google Cloud Run**.

Faculty and academic staff can ask questions in plain English—"Which students in B.Tech CSE semester 3 have attendance below 75%?"—and the system translates the question into SQL via AlloyDB AI's natural-language engine, executes it safely, and displays the results.

---

## Architecture

```
┌──────────────┐       ┌─────────────────┐       ┌────────────────────────┐
│   Browser    │◄─────►│  Cloud Run      │◄─────►│  AlloyDB (PostgreSQL)  │
│  (HTML/JS)   │       │  FastAPI + Uvi  │       │  + AlloyDB AI NL→SQL   │
└──────────────┘       └─────────────────┘       └────────────────────────┘
```

- **Frontend** – Vanilla HTML / CSS / JS served by FastAPI (Jinja2 templates)
- **Backend** – Python 3.11, FastAPI, asyncpg for async DB access
- **Database** – AlloyDB for PostgreSQL with the `alloydb_ai_nl` natural-language extension
- **Deployment** – Docker container on Google Cloud Run

---

## Project Structure

```
.
├── app/
│   ├── __init__.py
│   ├── config.py          # Settings from environment variables
│   ├── db.py              # Async database connection pool
│   ├── main.py            # FastAPI application entry point
│   ├── routers/
│   │   ├── __init__.py
│   │   ├── pages.py       # HTML page routes
│   │   └── api.py         # JSON API routes
│   ├── services/
│   │   ├── __init__.py
│   │   └── nlq_service.py # AlloyDB AI NL query service
│   ├── templates/
│   │   ├── base.html
│   │   ├── index.html
│   │   └── query.html
│   └── static/
│       ├── css/
│       │   └── styles.css
│       └── js/
│           └── app.js
├── db/
│   ├── schema.sql         # Full DDL (CREATE TABLE, COMMENTs)
│   ├── alloydb_ai_setup.sql  # NL config registration
│   └── seed_data.sql      # Synthetic demo data
├── requirements.txt
├── Dockerfile
└── README.md
```

---

## Local Development

### Prerequisites
- Python 3.11+
- Access to an AlloyDB instance with AlloyDB AI enabled

### Setup

```bash
# Create and activate virtual environment
python -m venv venv
# Windows
venv\Scripts\activate
# Linux/macOS
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt
```

### Environment Variables

Create a `.env` file (or export directly):

```env
DB_HOST=<alloydb-ip-or-psc-endpoint>
DB_PORT=5432
DB_NAME=learning_analytics
DB_USER=postgres
DB_PASSWORD=<your-password>
DB_SSL_MODE=require
ALLOYDB_NL_CONFIG_ID=learning_analytics_config
```

### Run

```bash
uvicorn app.main:app --reload --host 0.0.0.0 --port 8080
```

Open http://localhost:8080

---

## Database Setup

Run the SQL scripts against your AlloyDB instance in order:

```bash
psql -h $DB_HOST -U $DB_USER -d $DB_NAME -f db/schema.sql
psql -h $DB_HOST -U $DB_USER -d $DB_NAME -f db/seed_data.sql
psql -h $DB_HOST -U $DB_USER -d $DB_NAME -f db/alloydb_ai_setup.sql
```

---

## Deploy to Cloud Run

### Build & Push

```bash
# Set your project
export PROJECT_ID=your-gcp-project-id
export REGION=us-central1

# Build the container
gcloud builds submit --tag gcr.io/$PROJECT_ID/learning-analytics-explorer

# Deploy
gcloud run deploy learning-analytics-explorer \
  --image gcr.io/$PROJECT_ID/learning-analytics-explorer \
  --region $REGION \
  --platform managed \
  --allow-unauthenticated \
  --port 8080 \
  --vpc-connector <your-vpc-connector> \
  --set-env-vars "DB_HOST=<alloydb-ip>,DB_PORT=5432,DB_NAME=learning_analytics,DB_USER=postgres,DB_PASSWORD=<password>,DB_SSL_MODE=require,ALLOYDB_NL_CONFIG_ID=learning_analytics_config"
```

> **Note:** Ensure your Cloud Run service has network access to AlloyDB via a VPC connector or Private Service Connect.

---

## License

MIT
