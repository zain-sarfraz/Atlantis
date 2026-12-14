ATLANTIS / LIMIRIA — FULL PROJECT SHARE
========================================
Date: 2026-11-02 20:09
Git commit: 37f36de (also on GitHub main)

CONTENTS
--------
- Full project code (Atlantis frontend + backend + admin)
- atlantis_local_db.sql  ← IMPORT THIS DB (camelCase tables + blockReason)
- DEPLOY_FOR_LIVE.sql    ← optional small patch only (not needed if full DB imported)

HOW TO USE ON LIVE
------------------
1) Deploy/replace FULL project code
2) Frontend: npm install && npm run build  (set VITE_API_URL to live backend)
3) Backend:  npm install && npx prisma generate && restart service
4) phpMyAdmin: select LIVE database → Import → atlantis_local_db.sql
   (NO CREATE DATABASE in file — select DB first)
5) Hard refresh site
6) Optional: Admin → Sync Lodgify

IMPORTANT
---------
- Do NOT use old atlantis_db.sql with CREATE DATABASE if live already has a DB
- Use atlantis_local_db.sql from this folder
- .env not included — keep live server secrets as-is (LODGIFY_*, DATABASE_URL, etc.)

GitHub mirror: https://github.com/zain-sarfraz/Atlantis
