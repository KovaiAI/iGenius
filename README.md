# iGenius

Software development and IT services company website built with **Nuxt 3** (Vue 3 front end and server API) and **MySQL**.

## Features
- Responsive header with logo and mobile menu
- Home page with hero banner and animated background
- About Us, Services (data from MySQL) and Contact Us pages
- Contact form stored in MySQL with server-side validation
- Footer and copyright section on every page

## Project structure
```
app.vue                  App root
layouts/default.vue      Shared header, main slot, footer
components/              AppLogo, AppHeader, AppFooter, HeroBanner
pages/                   index (Home), about, services, contact
server/api/              services.get.ts, contact.post.ts
server/utils/db.ts       MySQL connection pool
server/database/schema.sql  Database schema and seed data
assets/css/main.css      Global styles
```

## Setup
1. Requirements: Node.js 18.x or newer, MySQL 8.x.
2. Create the database:
   ```bash
   mysql -u root -p < server/database/schema.sql
   ```
3. Create a DB user (optional but recommended) and copy the env file:
   ```bash
   cp .env.example .env
   ```
   Update `NUXT_DB_*` values in `.env`.
4. Install and run:
   ```bash
   npm install
   npm run dev        # http://localhost:3000
   ```

## Production
```bash
npm run build
npm run start
```

## Pushing to GitHub
```bash
git init -b main
git add .
git commit -m "Initial iGenius project: Nuxt 3 + MySQL"
git remote add origin https://github.com/Gayathridevikkd/iGenius.git
git push -u origin main
```

## Notes
- Update the placeholder contact details in `components/AppFooter.vue` and `pages/contact.vue`.
- Company name is currently set to "iGenius Technologies Pvt. Ltd." in the copyright line.
