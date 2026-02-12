# Perpetuals Market Regime & Crowding Detector (Perps + Sentiment)

## Overview
This project builds a production-minded analytics and modeling pipeline for perpetual futures markets. We combine on-chain/perps telemetry (volume, open interest, funding, liquidations) with Transformer-based social text sentiment to (1) characterize market regimes, (2) quantify narrative–price divergences, and (3) predict market stress signals such as volatility and liquidation risk.

The goal is to demonstrate a complete data science workflow suitable for consumer fintech / growth analytics roles: data ingestion, scalable transformations, data quality, statistical inference, ML modeling, orchestration, and stakeholder-ready storytelling.

---

## Core Questions
1. **Market Regimes:** What distinct market states exist (quiet, trending, mean-reverting, liquidation-prone), and how do they vary by token and venue?
2. **Crowding & Risk:** How do open interest and funding interact with volatility and liquidation dynamics?
3. **Narrative–Price Discrepancy:** When sentiment diverges from price action, does that precede volatility spikes, funding normalization, or reversals?
4. **Predictive Value:** Do sentiment features add incremental predictive power for stress regimes, liquidation risk, or volatility beyond market telemetry alone?
5. **Venue Comparison:** Which venues exhibit stronger “stress signatures” under comparable market conditions?

---

## Data Sources
- **Dune Analytics**: Perps telemetry (and/or derived aggregates) for volume, OI, funding, liquidations by venue/token/time.
- **Social text feeds** (TBD by implementation): token-level mentions and text used to compute sentiment and narrative intensity.

---

## Tech Stack
### Data Engineering / Infrastructure
- **Docker**: reproducible environment, non-root runtime user, clean build context via `.dockerignore`.
- **AWS (planned)**: S3 for raw/curated/gold storage; optional Athena/Glue or Redshift for queryable analytics.
- **Airflow (planned)**: orchestration for scheduled extracts, transforms, validation, and model retraining.
- **PySpark (planned)**: scalable transformations and feature engineering.

### NLP
- **Hugging Face Transformers (planned)**: sentiment inference and optional finetuning for crypto-specific sentiment classification.

### Statistics & Machine Learning
- **Statistical modeling**: interpretable baselines and hypothesis testing (e.g., regression, event studies).
- **ML modeling**: regime classification and risk prediction (volatility / liquidation risk) with time-aware evaluation.

### Analytics & Visualization
- **Streamlit / Plotly (planned)**: interactive dashboard for regimes, crowding, divergences, and model outputs.

---

## Project Structure (Planned)
- `src/` — application entrypoints and pipeline code
- `pipelines/` — Airflow DAGs (extract → load → transform → validate → train)
- `warehouse/` — curated analytic tables (raw → curated → gold)
- `models/` — training, evaluation, model cards, drift notes
- `apps/` — dashboards and reporting views
- `docs/` — metric definitions, experiment design, governance notes

---

## Pipeline Plan (Ordered Steps)
### Step 0 — Reproducible Environment & Repo Setup
- Initialize the repository with Docker, venv-in-container workflow, non-root user, and `.dockerignore`.
- Establish dependency pinning and consistent run commands.

### Step 1 — Extract Perps Telemetry (Dune)
- Pull perps market metrics (volume, open interest, funding, liquidations) by venue/token/time.
- Store raw extracts in an immutable format for replayable processing.

### Step 2 — Extract Social Text + Compute Sentiment (Transformers)
- Collect token-linked social text and compute sentiment scores and narrative intensity.
- Aggregate sentiment to consistent time buckets aligned to perps telemetry.

### Step 3 — Land Raw Data in AWS S3 (Raw Zone)
- Store raw perps and social data in S3 with partitioning by date/time and source.
- Maintain clear lineage for each ingestion run.

### Step 4 — Transform with PySpark (Curated → Gold)
- Build analytics-ready tables:
  - fact_perps_metrics (token/venue/time)
  - fact_sentiment (token/time)
  - gold_perps_sentiment_hourly (joined features)
- Implement deterministic feature engineering for modeling and dashboards.

### Step 5 — Data Quality & Monitoring (Great Expectations)
- Validate schema, null rates, value ranges, timestamp continuity, and anomaly checks.
- Fail fast on broken data and log validation results.

### Step 6 — Exploratory Analytics & Regime Definition
- Define regimes using measurable indicators (e.g., volatility bands, funding/OI thresholds, liquidation clustering proxies).
- Compare regimes across tokens and venues.

### Step 7 — Discrepancy Detection (Sentiment vs Price/Returns)
- Define and compute a discrepancy score between standardized sentiment and standardized returns (and/or funding/OI).
- Identify divergence episodes and quantify their association with subsequent risk outcomes.

### Step 8 — Predictive Modeling (Time-Aware)
- Primary targets:
  - regime classification
  - volatility prediction
  - liquidation risk classification
- Evaluate via walk-forward / time-split methods and calibration checks.
- Document limitations and drift risks.

### Step 9 — Orchestration with Airflow
- Schedule hourly/daily updates: extract → transform → validate → train → publish.
- Add backfills and monitoring hooks.

### Step 10 — Dashboard & Stakeholder Storytelling
- Provide an interactive view of:
  - regimes over time
  - crowding indicators (OI/funding)
  - discrepancy episodes
  - model-driven risk signals
- Summarize findings as concise decision-ready insights.

### Step 11 — Portfolio Polish
- Write a clear README, metric dictionary, and model card.
- Include a short “executive narrative” and reproducibility instructions.

---

## Current Status
- Step 0: in progress (Docker + non-root user + `.dockerignore` + environment variable injection)
- Subsequent steps: planned and will be implemented iteratively

---

## How to Run (Development)
- Build a Docker image from the repo root.
- Run the container while injecting environment variables (e.g., Dune API key) via an env file.

(Implementation details will be added as the pipeline matures.)

---

## Roadmap
- Add Dune query ingestion + raw zone storage
- Add social ingestion + sentiment layer
- Establish curated/gold tables with Spark
- Introduce data validation and monitoring
- Build baseline analytics + discrepancy detection
- Train first regime/risk models
- Deploy dashboard

---

## License
TBD
