# RICE Feature Prioritization

Prioritization of 8 candidate features for the Campus Placement Preparation Tool MVP using:

```text
RICE Score = (Reach × Impact × Confidence) / Effort
```

## Scoring Assumptions

- **Reach:** Estimated active students impacted per semester (baseline: 1,000 students).
- **Impact:** `3` = Massive, `2` = High, `1` = Medium, `0.5` = Low, `0.25` = Minimal.
- **Confidence:** Evidence strength from SQL findings and student interviews (`100%` High, `80–90%` Medium-High, `70%` Medium, `50–60%` Low).
- **Effort:** Total engineering, design, and content work in person-weeks.

## Feature Matrix

| Rank | Feature | Reach | Impact | Confidence | Effort (pw) | RICE Score |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| 1 | **Employability Readiness Diagnostic & Study Plan** | 950 | 3 | 90% | 3 | **855.0** |
| 2 | **Experience Gap Builder (Guided Mini-Projects)** | 800 | 3 | 85% | 4 | **510.0** |
| 3 | Targeted Weak-Topic Practice Drills | 850 | 2 | 80% | 4 | 340.0 |
| 4 | NIRF-Benchmarked Progress Tracker | 700 | 1 | 80% | 2 | 280.0 |
| 5 | Resume Keyword Checker | 750 | 1 | 70% | 2 | 262.5 |
| 6 | Peer Mock Interview Matching | 500 | 2 | 60% | 5 | 120.0 |
| 7 | Alumni Mentorship Feed | 400 | 1 | 50% | 6 | 33.3 |
| 8 | Placement Cell Admin Dashboard | 150 | 1 | 70% | 5 | 21.0 |

## Rationale for Top 2 MVP Features

1. **Employability Readiness Diagnostic & Study Plan (855.0)**
   Our SQL analysis shows that students scoring 80+ on the employability test achieve **79–85%** placement, while students below 60% degree percentage drop to **30.00%** placement (vs **89.29%** for 70–79.99%). Nearly every student needs a fast baseline check and a clear weekly plan before investing weeks into random prep. With low effort (3 person-weeks) and broad reach, this drives immediate activation.

2. **Experience Gap Builder (510.0)**
   Prior work experience is the single strongest lever in the dataset: **86.49%** placed with experience vs **59.57%** without—a **26.92 percentage-point gap**. Since Tier-2/3 students rarely have formal internships before placement season, structured, resume-ready mini-projects directly close that gap with higher impact and lower operational risk than building a two-sided mentorship or interview marketplace.

Features ranked 3–8 are deferred to post-MVP iterations so the team can validate retention and completion first.
