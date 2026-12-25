# Usability Testing & Prototype Report

[Figma Prototype Link](https://www.figma.com/proto/hK9auOf5DUYgJ7FCOcU5Ii/Campus-Placement-Prep-Tool-%E2%80%94-MVP-Prototype?node-id=1-2&p=f&t=ceM9nKOQ1S43xZt7-0&scaling=min-zoom&content-scaling=fixed&page-id=0%3A1&starting-point-node-id=1%3A2)

---

## 1. Prototype Overview

The clickable Figma prototype covers the **2 MVP features** prioritized in [RICE_prioritization.md](../docs/RICE_prioritization.md) for responsive web:

### Feature 1: Employability Readiness Diagnostic & Study Plan (RICE: 855.0)
- **Onboarding & Diagnostic Intro:** Explains the 25-minute timed baseline covering aptitude, fundamentals, and problem-solving.
- **Timed Assessment Screen:** Single-question view with a countdown timer, progress bar, and option to flag questions for review.
- **Readiness Results Dashboard:** Displays the overall score against the **80+ employability benchmark** with topic-level breakdowns.
- **Auto-Generated 4-Week Study Plan:** Actionable weekly checklist prioritized by the student's weakest areas.

### Feature 2: Experience Gap Builder â€” Guided Mini-Projects (RICE: 510.0)
- **Project Library:** Curated catalog of 4â€“6 portfolio-ready mini-projects scoped to 6â€“10 hours each, tagged by skill and difficulty.
- **Project Detail & Workspace:** Step-by-step milestones, downloadable starter templates, and a final self-review submission checklist.
- **Progress Tracker:** Visual milestone completion bar designed to support multi-session return visits.

---

## 2. Test Protocol

- **Participants:** 10 pre-final and final-year undergraduate students from Tier-2 and Tier-3 colleges with no prior formal work experience.
- **Format:** Moderated 20-minute remote sessions using the think-aloud method on the clickable Figma prototype.
- **Core Tasks Tested:**
  1. Start the baseline diagnostic, flag one question, and complete the submission flow.
  2. Interpret the readiness score and identify the weakest skill area.
  3. Locate and open the first recommended task in the 4-week study plan.
  4. Browse the mini-project library, filter for a beginner-friendly project, and inspect its milestone checklist.
- **Overall Task Completion Rate:** **90%** (36 / 40 tasks completed independently on the first run).
  - Task 1 (Start & complete diagnostic): 10/10
  - Task 2 (Interpret score & weak areas): 8/10
  - Task 3 (Start first study plan task): 9/10
  - Task 4 (Select mini-project & review milestones): 9/10

---

## 3. Design Changes Based on Student Feedback

| # | Issue Observed | Evidence from Testing | Design Change Implemented |
| :-: | :--- | :--- | :--- |
| 1 | Confusion over the readiness score scale | 6/10 students were unsure whether their score was a raw percentage or percentile, and 2/10 missed the 80+ benchmark context. | Added a labeled horizontal benchmark bar showing the student's score next to the **80+ Target Zone** with a one-line explanation. |
| 2 | Drop-off risk after viewing results | 5/10 students paused after reading their score and asked "What should I click next?" instead of scrolling to the 4-week plan. | Added a pinned **"Start Your First 15-Min Task"** CTA directly below the score card to route students straight into Week 1. |
| 3 | Anxiety about committing to a mini-project | 7/10 students hesitated before clicking into a project card because total time and prerequisite skills were hidden inside the detail page. | Surfaced **estimated hours (6â€“10 hrs)**, difficulty tag, and a "No prior experience needed" badge directly on each project card. |
| 4 | Unclear milestone completion expectations | 4/10 students did not know what counted as "done" for a mini-project milestone or how to talk about it in interviews. | Replaced plain checkboxes with expandable milestones containing a concrete **done-criteria checklist** and a sample resume bullet. |

### Next Steps
- Re-test the updated Figma screens with 3â€“5 new students before engineering handoff.
- Track the **7-day return rate (35% target)** and **activation rate (70% target)** during the semester pilot defined in [PRD.md](../docs/PRD.md).
