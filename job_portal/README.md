# Job Portal

A Rails job portal with three roles: admin, employer, and candidate.

## Features

- Devise authentication with role-based registration.
- Pundit authorization for jobs, applications, and admin screens.
- PostgreSQL-backed data model for users, jobs, and applications.
- Active Storage resume uploads with PDF/DOC/DOCX validation.
- Bootstrap 5 UI with public job search and role dashboards.
- Paginated job listings with search and filters.

## Setup

1. Copy the sample environment file:

	```bash
	cp .env.example .env
	```
************************************
2. Install gems:

	```bash
	bundle install
	```
******************************
3. Create and migrate the database:

	```bash
	bin/rails db:create
	bin/rails db:migrate
	```

4. Load seed data:

	```bash
	bin/rails db:seed
	```

5. Start the server:

	```bash
	bin/rails server
	```

## Default Credentials

- Admin: admin@portal.com / password123
- Employer: employer1@portal.com / password123
- Candidate: candidate1@portal.com / password123

## Search and Filters

The public jobs page supports search by title or company, filtering by location, and filtering by job type.

## Notes

- Employer registrations are allowed through Devise; admin accounts are seed-only.
- Resume uploads accept PDF, DOC, and DOCX files up to 5 MB.
