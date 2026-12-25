# PRD: Campus Placement Preparation Tool

**Status:** Draft (MVP)  
**Target Release:** Semester Pilot  
**Related Doc:** [RICE_prioritization.md](RICE_prioritization.md)

---

## 1. Problem Statement

Campus placement outcomes vary sharply by college tier, prior experience, and readiness. In our PostgreSQL analysis of **215 Kaggle student records**:

- Overall placement rate is **68.84%**, with a median salary of **2.65 LPA**.
- **Work experience** creates the largest gap: **86.49%** placed with experience vs **59.57%** without.
- **Academic standing** strongly predicts outcomes: students below **60%** degree percentage are placed at **30.00%**, compared to **89.29%** for the **70–79.99%** band.
- **Employability test scores** of **80+** correspond to **79–85%** placement rates.
- **Institutional benchmarks** reinforce the gap: **NIRF Top 100** colleges average **80–84%** placement, while **150+** ranked colleges average **62.00%**.

Students at lower-ranked colleges face a compounding disadvantage: limited structured guidance, no prior work experience, and no early signal on whether they are actually placement-ready.

---

## 2. Target User Persona

- **Who:** Pre-final and final-year undergraduate students at Tier-2 and Tier-3 colleges.
- **Background:** No prior formal work experience or internships; average academic band (60–75%).
- **Pain Points:** Unsure which gaps matter most to recruiters; overwhelmed by generic prep playlists; nothing practical to show on a resume.
- **Goal:** Reach a verifiable level of employability and complete 1–2 practical projects before campus drives begin.

---

## 3. Explicit Non-Goals (Out of Scope for MVP)

The MVP will **not** build:

- College placement cell (TPO) admin dashboards or institutional reporting tools.
- Two-sided peer mock interview scheduling or live alumni mentorship marketplaces.
- Automated job boards, recruiter portals, or direct application tracking.
- AI-generated full resumes or cover letters.
- Native mobile apps (responsive web only).

---

## 4. Success Metrics

| Metric | Target | Definition |
| :--- | :---: | :--- |
| **7-day return rate (Primary)** | **35%** | % of newly activated students who return within 7 days of signup |
| Activation rate | 70% | % of signups who complete the initial diagnostic within 24 hours |
| Study plan completion | 45% | % of activated users who finish at least 3 weekly plan tasks |
| Mini-project completion | 25% | % of activated users who submit 1 completed guided mini-project |
| Diagnostic score lift | +12 pts | Average score improvement on re-assessment after 4 weeks |

---

## 5. MVP Scope

Based on the [RICE prioritization matrix](RICE_prioritization.md), the MVP ships only the **top 2 features**:

### 1. Employability Readiness Diagnostic & Study Plan (RICE: 855.0)
- 25-minute timed baseline assessment covering core aptitude, fundamentals, and problem-solving.
- Instant readiness score mapped against the 80+ employability benchmark.
- Auto-generated 4-week study checklist tailored to the student's weakest areas.

### 2. Experience Gap Builder — Guided Mini-Projects (RICE: 510.0)
- Curated library of 4–6 self-contained, portfolio-ready mini-projects scoped to 6–10 hours each.
- Step-by-step milestones, starter templates, and a final submission checklist so students can articulate impact in interviews.
- Progress indicator designed to keep students returning across multiple sessions.

---

## 6. Risks & Open Questions

### Risks
- **Drop-off after the diagnostic:** Students may view their score and churn without starting a study plan or project. *Mitigation:* Immediately route results to one recommended 15-minute first task.
- **Unverified project quality:** Without human review, completed mini-projects may lack rigor. *Mitigation:* Provide concrete rubric checklists and sample outputs for self-review.
- **Data generalizability:** The 215-student Kaggle dataset is small and historical; actual campus placement cutoffs may differ by branch and hiring cycle.

### Open Questions
- Should the diagnostic score be shared with faculty mentors in a future phase, or remain strictly private to encourage honest attempts?
- What is the right project difficulty balance for students who have never built an end-to-end project before?
- Does adding lightweight streak reminders improve the 7-day return rate without causing notification fatigue?
