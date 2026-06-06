
# 🌍 Geolocation API

A Ruby on Rails REST API that stores and retrieves geolocation data for IP addresses or URLs using an external provider (Ipstack).

The system is designed with a **pluggable provider architecture**, making it easy to switch geolocation providers in the future.

---

# 🚀 Features

- Create geolocation data from IP or URL
- Retrieve stored geolocation data
- Delete geolocation records
- External API integration (Ipstack)
- Provider abstraction layer
- JSON API responses
- Request authentication
- RSpec test coverage
- Dockerized setup
- Cache-friendly service layer design

---

# 🧱 Tech Stack

- Ruby on Rails (API mode)
- PostgreSQL
- RSpec
- Docker & Docker Compose

---

# 📁 Project Structure

```
app/
├── controllers/
├── models/
├── services/
│   └── geolocation_service.rb
├── providers/
│   ├── base_provider.rb
│   └── ipstack_provider.rb
```

---

# 🔐 Authentication

All API requests require:

```http
Authorization: secret
```

You can configure this in environment variables.

---

# ⚙️ Environment Variables

Create a `.env` file:

```env
IPSTACK_API_KEY=your_api_key
API_AUTH_TOKEN=secret
```

---

# 🚀 Running the Project (Recommended)

### First Time Setup

```bash
chmod +x setup.sh reset.sh
./setup.sh
```

This will:

- Build Docker containers
- Start services
- Create database
- Run migrations
- Run test suite

---

### Full Reset (Clean State)

```bash
./reset.sh
```

This will:

- Stop containers
- Remove volumes
- Clean Docker cache
---

# 🐳 Manual Docker Commands (Optional)

If you prefer manual execution:

```bash
docker compose build
docker compose up -d
docker compose exec api rails db:create
docker compose exec api rails db:migrate
docker compose exec api bundle exec rspec
```

---

# 🧪 Running Tests

### Run all tests

```bash
docker compose exec api bundle exec rspec
```

### Run specific folder

```bash
docker compose exec api bundle exec rspec spec/requests
docker compose exec api bundle exec rspec spec/services
```

### Run single file

```bash
docker compose exec api bundle exec rspec spec/requests/geolocations_spec.rb
```

---

# 📡 API Endpoints

Base URL:

```
http://localhost:3000/api/v1
```

---
# 📌 CURL COMMANDS

## ➕ Create Geolocation

```bash
curl -X POST http://localhost:3000/api/v1/geolocations \
  -H "Authorization: secret" \
  -H "Content-Type: application/json" \
  -d '{"query":"8.8.8.8"}'
```

---

## 🔍 Get Geolocation

```bash
curl -X GET "http://localhost:3000/api/v1/geolocations?query=8.8.8.8" \
  -H "Authorization: secret"
```

---

## ❌ Delete Geolocation

```bash
curl -X DELETE "http://localhost:3000/api/v1/geolocations?query=8.8.8.8" \
  -H "Authorization: secret"
```

---

## ⚠️ Notes

- Replace `8.8.8.8` with any valid IP address or URL used as query.
- All endpoints require `Authorization` header.
- API runs on `http://localhost:3000` by default.
```
---

# 🧠 Design Decisions

## 🔌 Provider Abstraction

Geolocation providers are abstracted via:

- `Providers::BaseProvider`
- `Providers::IpstackProvider`

This allows swapping external APIs without changing business logic.

---

## 🧩 Service Layer

All business logic is handled in:

```
GeolocationService
```

Benefits:

- Keeps controllers thin
- Improves testability
- Centralizes logic

---

## ⚡ Caching Strategy

- Avoid duplicate external API calls
- Reuse existing DB records for same query

---

## ❗ Error Handling

Handles:

- Invalid queries
- Missing records
- External API failures
- Authentication errors

---

# 🧪 Testing Strategy

- Request specs for API endpoints
- Service specs for business logic
- Mocked external API calls
- Concurrency test for duplicate requests

---

# 👨‍💻 Author

Puneet Gupta
