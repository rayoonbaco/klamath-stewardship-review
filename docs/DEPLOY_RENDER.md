# Deploy to Render

## Goal

Launch the static Klamath Stewardship Review Agent as a public proof-of-work demo.

## Local test

From the project folder:

```cmd
npm install
npm start
```

Open:

```text
http://localhost:10000/
```

## Git commands

Use only project-specific staging. Do not use `git add .` from a parent folder.

```cmd
cd C:\PROJECTS\klamath_stewardship_pass5
git init
git status
git add index.html css\styles.css js\app.js data\*.json docs\*.md smoke_tests\*.bat smoke_tests\*.sh smoke_tests\SMOKE_TESTS.md README.md START_HERE.bat START_SERVER_LOCAL.bat package.json server.js render.yaml assets\klamath_placeholder.svg design\pass2_dashboard_vision.png
git commit -m "Launch Klamath stewardship review proof"
```

Then connect or push to your GitHub repo and create a new Render Web Service.

## Render settings

- Environment: Node
- Build command: `npm install`
- Start command: `npm start`

## After deploy

Open the Render URL and verify:

- dashboard loads
- Leaflet map loads
- layer controls appear
- evidence packet opens
- boundary language is visible
