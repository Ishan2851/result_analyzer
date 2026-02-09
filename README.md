# Result Analyzer

## About

This is a Ruby on Rails application that receives student test results from an external service and performs daily and monthly result calculations.

The focus of this project is to demonstrate understanding of the problem, clean structure, and a clear approach.

---

## Tech Stack

* Ruby 3.x
* Rails 8.x
* PostgreSQL

---

## Setup

```bash
git clone <repository-url>
cd result_analyzer
bundle install
bin/rails db:create db:migrate
```

Run tests:

```bash
bundle exec rspec
```

Start the server:

```bash
bin/rails server
```

---

## API Endpoint

### Create Result

```
POST /api/v1/results
```

Request body:

```json
{
  "student_name": "John Doe",
  "subject": "Maths",
  "marks": 85
}
```

---

## How It Works

### Daily Result Stats

* Runs at end of day
* Groups results by subject
* Calculates daily high, daily low, and result count
* Stores the data in `daily_result_stats`

### Monthly Result Averages

* Runs on Monday of the week containing the third Wednesday
* Uses daily result stats
* Ensures a minimum of 200 results
* Stores averages in `monthly_result_averages`

---

## Scheduling (6 PM)

The 6 PM logic is not hardcoded in Rails.

Example cron job:

```bash
0 18 * * * rails runner "Eod::DailyProcessor.call"
```

---

## Database Tables

* `results` – stores raw result data
* `daily_result_stats` – stores daily aggregated data
* `monthly_result_averages` – stores monthly aggregated data

---

## Notes

* Controllers are kept minimal
* Business logic lives in service objects
* Background jobs are intentionally not used
* Design favors clarity over optimization

---

## End
