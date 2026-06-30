# Render Style Hotfix

Problem observed on Render: the dashboard loaded as plain HTML, meaning the external CSS/JS assets were not being applied in the live environment.

Fix applied: CSS and JavaScript are now embedded directly inside `index.html` so the public Render page cannot lose styling or lens interactions because of asset path or caching issues.

External `css/styles.css` and `js/app.js` are still retained for audit and local development, but the production dashboard is self-contained.

Final verification target:
- dashboard renders with dark product styling
- lens buttons switch surfaces and update intelligence text
- case study opens
- evidence dialog opens
