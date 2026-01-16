# HR Portal (Rails + PostgreSQL)

Role-based HR portal for managing employees, attendance, leaves, payroll basics, and HR announcements.

## Tech Stack

- Ruby on Rails 8
- PostgreSQL
- Bootstrap 5 (CDN)
- Devise + Pundit
- ActiveStorage for uploads

## Setup

1) Install gems

```bash
bundle install
```

2) Configure database

```bash
bin/rails db:create db:migrate db:seed
```

3) Run the server

```bash
bin/rails server
```

Visit `http://localhost:3000`.

## Seeded Accounts

- Admin: `admin@company.com` / `password123`
- HR: `hr@company.com` / `password123`
- Manager: `manager@company.com` / `password123`
- Employee: `employee@company.com` / `password123`

## Notes

- Attachments use ActiveStorage; local disk storage is configured by default.
- Role permissions are enforced via Pundit policies.
