# Domain Model — ApplyMate

## Core Entities

### User
- Job seeker who applies to positions
- Fields: email, password_digest, name, role

### JobPosting
- A job listing scraped or created manually
- Fields: title, company, location, description, url, salary_range, status

### Application
- A user's application to a job posting
- Fields: user_id, job_posting_id, status (draft/applied/interview/offer/rejected), applied_at, notes

### Resume
- User's uploaded resume
- Fields: user_id, file_url, is_default

### Company
- Employer entity
- Fields: name, website, industry, size

## Status Flows

### Application Status
draft → applied → interview → offer / rejected
