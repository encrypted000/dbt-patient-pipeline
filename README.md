# 🏥 dbt Patient Pipeline

> A dbt analytics engineering project modelling synthetic NHS patient data — built as certification prep for the dbt Analytics Engineering exam.

![dbt](https://img.shields.io/badge/dbt-1.7.17-orange?logo=dbt)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15-blue?logo=postgresql)
![Python](https://img.shields.io/badge/Python-3.11-yellow?logo=python)
![License](https://img.shields.io/badge/license-MIT-green)

---

## 📋 Overview

This project demonstrates a full end-to-end dbt analytics engineering pipeline built on synthetic NHS patient data. It covers every core concept tested in the **dbt Analytics Engineering Certification exam** — from raw source modelling through to deployment-ready mart tables, with testing, documentation, macros, incremental models, and snapshots throughout.

The pipeline transforms raw hospital data (patients, visits, and lab results) into clean, tested, documented reporting tables ready for use in BI tools like Power BI or Streamlit dashboards.

---

## 🏗️ Project Architecture

```
Raw PostgreSQL (raw schema)
        │
        ├── raw.patients
        ├── raw.visits
        └── raw.lab_results
                │
                ▼
        Staging Layer (views)
        │
        ├── stg_patients
        ├── stg_visits
        └── stg_lab_results
                │
                ▼
        Marts Layer (tables)
        │
        ├── mart_patient_summary
        └── mart_lab_results
```

---

## 🛠️ Tech Stack

| Tool | Version | Purpose |
|---|---|---|
| dbt Core | 1.7.17 | Transformation framework |
| PostgreSQL | 15 | Data warehouse |
| Python | 3.11.9 | Runtime environment |
| VS Code | Latest | IDE |
| dbt Power User | Latest | VS Code extension for lineage & docs |

---

## 📁 Project Structure

```
patients_pipeline/
├── dbt_project.yml              # Main project configuration
├── packages.yml                 # dbt package dependencies
├── models/
│   ├── staging/
│   │   ├── sources.yml          # Source definitions & freshness checks
│   │   ├── stg_patients.yml     # Tests & documentation for staging models
│   │   ├── staging.md           # Doc blocks for staging models
│   │   ├── stg_patients.sql     # Cleaned patient records
│   │   ├── stg_visits.sql       # Cleaned hospital visit records
│   │   └── stg_lab_results.sql  # Cleaned lab test results
│   └── marts/
│       ├── marts.yml            # Tests & documentation for mart models
│       ├── mart_patient_summary.sql  # Patient-level summary with visit history
│       └── mart_lab_results.sql     # Enriched lab results with patient context
├── tests/
│   └── assert_positive_lab_values.sql  # Singular test for data quality
├── macros/                      # Reusable Jinja macros
├── seeds/                       # Static reference data (CSV)
├── snapshots/                   # SCD Type 2 change tracking
└── analyses/                    # Ad hoc analytical queries
```

---

## 📦 Modules Covered

This project was built module by module, covering the full dbt Analytics Engineering Certification curriculum:

### Module 1 — Project Structure & Setup
- dbt Core installation and configuration
- `dbt_project.yml` and `profiles.yml` setup
- Connecting to PostgreSQL
- Core dbt commands: `dbt run`, `dbt test`, `dbt build`, `dbt debug`

### Module 2 — Models & Materialisations
- Writing SQL models using the CTE pattern
- Materialisation strategies: `view`, `table`, `incremental`, `ephemeral`
- Setting materialisations globally in `dbt_project.yml`
- Overriding materialisations per model with `{{ config() }}`

### Module 3 — Sources & Staging Layer
- Defining sources in `sources.yml`
- Using `{{ source() }}` to reference raw tables
- Source freshness checks
- The staging layer pattern — one model per source table

### Module 4 — Refs, Dependencies & the DAG
- Using `{{ ref() }}` to reference other dbt models
- How dbt builds the Directed Acyclic Graph (DAG)
- Dependency ordering — dbt always runs upstream models first
- Viewing lineage in dbt docs and dbt Power User extension

### Module 5 — Testing
- Generic tests: `unique`, `not_null`, `accepted_values`, `relationships`
- Defining tests in YAML schema files
- Singular tests — custom SQL files in the `tests/` folder
- `dbt test` vs `dbt build`
- Making tests fail intentionally to understand failure output

### Module 6 — Documentation
- Inline descriptions in YAML files
- Doc blocks in `.md` files using `{% docs %}` syntax
- Referencing doc blocks with `"{{ doc('model_name') }}"`
- `dbt docs generate` and `dbt docs serve`
- Viewing the full documentation site at `localhost:8080`

### Module 7 — Jinja & Macros
- Jinja templating basics: variables, conditionals, loops
- Writing reusable macros in the `macros/` folder
- Using `{{ config() }}`, `{{ this }}`, `{{ target }}`
- Installing and using `dbt-utils` package
- Calling macros from models

### Module 8 — Incremental Models
- How incremental models work — full load vs incremental load
- `is_incremental()` filter
- `unique_key` for upsert vs append behaviour
- `--full-refresh` flag
- Late-arriving data strategies

### Module 9 — Seeds & Snapshots
- Loading static CSV reference data with `dbt seed`
- SCD Type 2 change tracking with snapshots
- `dbt snapshot` command
- `strategy: timestamp` vs `strategy: check`
- `dbt_valid_from` and `dbt_valid_to` columns

### Module 10 — Deployment & Orchestration
- dbt Cloud environments (dev vs prod)
- Job scheduling in dbt Cloud
- Model selectors and tags
- CI/CD concepts for dbt pipelines
- `dbt run --select` and `dbt run --exclude`

---

## 🚀 Getting Started

### Prerequisites

- Python 3.11
- PostgreSQL 15
- Git

### Installation

**1. Clone the repository**
```bash
git clone https://github.com/yourusername/dbt-patient-pipeline.git
cd dbt-patient-pipeline
```

**2. Create and activate a virtual environment**
```bash
python -m venv dbt-env

# Windows
dbt-env\Scripts\activate

# Mac/Linux
source dbt-env/bin/activate
```

**3. Install dbt**
```bash
pip install dbt-postgres==1.7.17
```

**4. Set up your PostgreSQL database**

Create the database and raw schema:
```sql
CREATE DATABASE patient_pipeline;
CREATE SCHEMA raw;
```

Run the seed SQL scripts in `/setup/` to create and populate the raw tables.

**5. Configure your profile**

Create `~/.dbt/profiles.yml`:
```yaml
patients_pipeline:
  target: dev
  outputs:
    dev:
      type: postgres
      host: localhost
      port: 5432
      user: your_username
      password: your_password
      dbname: patient_pipeline
      schema: dbt_dev
      threads: 4
```

**6. Verify your connection**
```bash
dbt debug
```

**7. Run the pipeline**
```bash
dbt build
```

---

## 📊 Key dbt Commands

| Command | Description |
|---|---|
| `dbt debug` | Test database connection |
| `dbt run` | Execute all models |
| `dbt test` | Run all data quality tests |
| `dbt build` | Run models + tests together in DAG order |
| `dbt docs generate` | Compile documentation |
| `dbt docs serve` | Host docs locally at localhost:8080 |
| `dbt snapshot` | Run snapshot models for SCD Type 2 |
| `dbt seed` | Load CSV seed files |
| `dbt run --full-refresh` | Force full rebuild of incremental models |
| `dbt run --select staging` | Run only staging models |

---

## 🧪 Data Quality Tests

| Model | Column | Test |
|---|---|---|
| stg_patients | patient_id | unique, not_null |
| stg_patients | nhs_number | unique, not_null |
| stg_patients | gender | accepted_values |
| stg_visits | visit_id | unique, not_null |
| stg_visits | patient_id | not_null, relationships |
| stg_lab_results | result_id | unique, not_null |
| stg_lab_results | patient_id | not_null, relationships |
| mart_patient_summary | patient_id | unique, not_null |
| mart_lab_results | result_id | unique, not_null |

**Singular tests:**
- `assert_positive_lab_values` — ensures no negative lab result values exist

---

## 📖 Certification Reference

This project was built as hands-on preparation for the **dbt Analytics Engineering Certification** by dbt Labs.

Useful resources:
- [dbt Documentation](https://docs.getdbt.com)
- [dbt Learn](https://courses.getdbt.com)
- [dbt Analytics Engineering Certification](https://www.getdbt.com/certifications/analytics-engineer-certification-exam)
- [dbt Discourse Community](https://discourse.getdbt.com)

---

## 👤 Author

**Bidhan**
Data Analytics Manager — UK Kidney Association
MSc Data Science & AI

----

## 📄 License

This project is licensed under the MIT License.
