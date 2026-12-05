# AI Data-Quality Agent

![Python 3.12](https://img.shields.io/badge/Python-3.12-177e89?style=flat) ![SQL SQLite](https://img.shields.io/badge/SQL-SQLite-177e89?style=flat) [![Portfolio checks](https://github.com/deepmittal0/ai-data-quality-agent/actions/workflows/portfolio.yml/badge.svg)](https://github.com/deepmittal0/ai-data-quality-agent/actions/workflows/portfolio.yml)

Ranks dataset fields by their share of missing values so analysts can investigate the largest gaps first.

## Business impact

Measured on the bundled synthetic fixture. These figures describe the example workload.

| Metric | Sample result |
|---|---:|
| Before failures | 1 |
| After failures | 0 |
| After checks | 2 |

The email rule fails before remediation. A 5% missing rate is accepted at the inclusive limit.

## Architecture

```mermaid
flowchart TD
    A["Batch observations · CSV"] --> B["Typed SQLite table"]
    B --> C["Data Quality rules"]
    C --> D["Decision rows"]
    C --> E["Three aggregate KPIs"]
    D --> F["Report view"]
    E --> F
```

## Features

- Inspect [input definitions](docs/data-dictionary.md) and change the [synthetic data](data/observations.csv).
- Trace a decision through the [query](sql/report.sql) and [metric formulas](docs/interpretation.md).
- Export report rows as CSV for downstream analysis.
- [data/failing.csv](data/failing.csv)
- [docs/rules.md](docs/rules.md)

## Tech stack

Python 3.12 · SQLite 3.37+ (STRICT tables). The main report uses the Python standard library.

## Screenshots and demo

![Measured sample results for AI Data-Quality Agent](assets/report-view.png)

[Open the HTML dashboard source](docs/dashboard.html) · [Original illustrated walkthrough](https://github.com/deepmittal0/ai-data-quality-agent/blob/project-improvements/example/walkthrough.mp4)


## Quick start

From the repository root, with Python 3.12 installed:

```sh
python report.py
python report.py --input data/observations.csv --csv
```

Open `docs/dashboard.html` in a browser for the bundled sample view. The live CLI recalculates every time it runs.

## Sample output

First decision row. [Full output](docs/sample-output.json).

```json
{
  "batch": "before",
  "field": "email",
  "missing_pct": 20.0,
  "result": "fail"
}
```

## Folder tree

```text
.github/
.gitignore
.pre-commit-config.yaml
assets/
data/
docs/
example/
portfolio-metadata.json
report.py
requirements-dev.txt
sql/
tests/
```

## Tests

```sh
python -m pip install -r requirements-dev.txt
python -m pytest --cov=report --cov-fail-under=60
```

The coverage gate applies to the reporting module. The reference fixture, CSV export, JSON output, malformed header and empty input are tested.


## Roadmap

Validate the decision rule on a larger authorised sample, record failure cases, and measure the effect on the decision described above.

## Author and contact

Deep Mittal · Bengaluru · [GitHub](https://github.com/deepmittal0) · [LinkedIn](https://www.linkedin.com/in/deepmittal0/) · [Email](mailto:itsdeepmittal@gmail.com)
