# CarbonShift Starter Repo

This archive contains a minimal starter implementation for the CarbonShift MVP:
- Smart contract (Hardhat/OpenZeppelin)
- Backend (Node.js/Express) with Postgres migrations
- ML verification service (Flask + scikit-learn toy model)
- Frontend (Expo React Native skeleton)
- Docker Compose wiring for local development

## Quick local steps
1. Start Postgres: `docker-compose up -d postgres`
2. Run DB migrations: `psql postgres://postgres:postgres@localhost:5432/carbonshift -f backend/src/db/migrations.sql`
3. Start backend: `cd backend && npm install && node src/index.js`
4. Train ML model & start ML service: `cd ml-service && pip install -r requirements.txt && python train.py && python app.py`
5. Start frontend: `cd frontend && npm install && expo start`

## Notes
- Fill in environment variables in `backend/.env.example` before running services that require blockchain interaction.
- This is a starter template for hackathons and prototyping; do not use keys in this repo in production.
