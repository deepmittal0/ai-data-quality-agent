# AI Data-Quality Agent

**Portfolio project #42**  
**Target roles:** AI  
**Suggested stack:** Python, SQL, LLM API

## Status
The runnable example below demonstrates one part of the proposed stack using Python and SQLite.

## Data and security
Use synthetic or authorized data only. Keep API keys in environment variables and do not commit credentials or personal/confidential data.

## Worked example

Identify fields whose missing rate exceeds 5%. Run the example from the repository root using Python 3. It uses the standard library and opens an in-memory database.

```sh
python example/run.py
```

### Expected output

```text
field | missing_pct
email | 15.0
region | 0.0
```

Change the synthetic observations in [fixture.sql](example/fixture.sql), then rerun to see how the result changes. The calculation and ordering are in [report.sql](example/report.sql).

[Watch the illustrated example (MP4)](example/walkthrough.mp4)
