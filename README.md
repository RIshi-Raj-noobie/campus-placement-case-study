[![SQL Analysis Verification](https://github.com/RIshi-Raj-noobie/campus-placement-case-study/actions/workflows/sql-check.yml/badge.svg)](https://github.com/RIshi-Raj-noobie/campus-placement-case-study/actions/workflows/sql-check.yml)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-336791?logo=postgresql&logoColor=white)
![Figma](https://img.shields.io/badge/Figma-Prototype-F24E1E?logo=figma&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)
# Campus Placement Preparation Tool: Product Case Study

A data-driven product case study identifying what drives campus placement outcomes and scoping an MVP to help Tier-2 and Tier-3 college students close the readiness and experience gap.

---

## Project Summary

Using PostgreSQL to analyze **215 student placement records** alongside **NIRF institutional benchmarks**, this case study moves from problem discovery to a scoped MVP and validated prototype:

1. **Data Analysis:** Quantified the impact of work experience, academics, employability test scores, and college tier on placement rates and salary.
2. **Product Definition:** Wrote a focused MVP PRD targeting pre-final and final-year students with no prior work experience.
3. **Prioritization:** Scored 8 candidate features with RICE and selected the top 2 for MVP.
4. **Validation:** Tested a clickable Figma prototype with 10 students and iterated on 4 key usability findings.

### Key SQL Findings

Numbers from [sql/02_analysis.sql](sql/02_analysis.sql) (referenced in [docs/PRD.md](docs/PRD.md) and [docs/RICE_prioritization.md](docs/RICE_prioritization.md)):

- **Overall Placement Rate:** **68.84%** across 215 students, with a median salary of **2.65 LPA**.
- **Work Experience Gap:** **86.49%** placed with prior experience vs **59.57%** without (**+26.92 percentage points**).
- **Academic Standing (`degree_p`):** Students below 60% are placed at **30.00%**, compared to **89.29%** in the 70â€“79.99% band.
- **Employability Test (`etest_p`):** Scores of **80+** correspond to **79â€“85%** placement rates.
- **NIRF Benchmarks:** Top 100 institutions average **80â€“84%** placement, while 150+ ranked institutions average **62.00%**.

---

## Documentation & Artifacts

- **PRD:** [docs/PRD.md](docs/PRD.md)
- **RICE Prioritization:** [docs/RICE_prioritization.md](docs/RICE_prioritization.md)
- **Usability Testing & Prototype:** [design/usability_testing.md](design/usability_testing.md)
- **SQL Analysis:** [sql/02_analysis.sql](sql/02_analysis.sql)

---

## Repository Structure

```text
campus-placement-case-study/
â”œâ”€â”€ data/
â”‚   â”œâ”€â”€ campus_recruitment.csv
â”‚   â””â”€â”€ nirf_placement_stats.csv
â”œâ”€â”€ design/
â”‚   â””â”€â”€ usability_testing.md
â”œâ”€â”€ docs/
â”‚   â”œâ”€â”€ PRD.md
â”‚   â””â”€â”€ RICE_prioritization.md
â”œâ”€â”€ sql/
â”‚   â”œâ”€â”€ 01_schema_and_load.sql
â”‚   â””â”€â”€ 02_analysis.sql
â”œâ”€â”€ docker-compose.yml
â”œâ”€â”€ LICENSE
â””â”€â”€ README.md
```

---

## Quick Start: Reproduce the SQL Analysis

Requires Docker and `psql` (or run `psql` inside the container).

1. **Start PostgreSQL:**
   ```bash
   docker compose up -d
   ```

2. **Load the schema and CSV datasets:**
   ```bash
   psql -h localhost -U postgres -d postgres -f sql/01_schema_and_load.sql
   ```

3. **Run the analysis queries:**
   ```bash
   psql -h localhost -U postgres -d postgres -f sql/02_analysis.sql
   ```

4. **Stop the container when finished:**
   ```bash
   docker compose down
   ```

---

## License

This project is licensed under the [MIT License](LICENSE).
