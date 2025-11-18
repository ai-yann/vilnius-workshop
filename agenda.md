# Workshop: Building Evaluation Harnesses for LLM Agents

## 1. Abstract

Modern GenAI applications aren't single prompts—they're agentic systems that plan, retrieve, and call tools. Shipping them reliably requires eval-first practices: treating tests as first-class citizens and iteratively improving toward measurable task success. In this full-day, hands-on workshop, Yann Stoneman will guide participants in building a pluggable evaluation harness for LLM agents and using it to iterate quickly: define programmatic success criteria, create gold-standard task sets, compare LLM-as-judge with deterministic checks, and calibrate rubrics. Attendees will leave with GitHub-ready notebooks, a reusable evaluation pipeline, and a practical playbook to raise task completion rates while controlling cost and latency in production.

## 2. Agenda

| Time | Session |
|------|---------|
| 09:00–09:20 | Welcome, goals, setup check |
| 09:20–11:15 | **Block 1** — Foundations |
| 11:15–11:40 | Break |
| 11:40–13:30 | **Block 2** — Iteration (Eval-Driven Development) |
| 13:30–14:15 | Lunch |
| 14:15–15:35 | **Block 3** — Applied Lab | Demos
| 15:35–16:00 | Break |
| 16:00–17:00 | **Block 4** — Demos and Q&A |

## 3. Block 2: Iteration (Eval-Driven Development)

### Group Exercise: Building Your Own Eval Harness

**Team Formation:**
- Group yourself into teams of 3-5 people

**Your Task:**

1. **Choose a use-case**
   - Select a real-world problem that can benefit from LLM agents
   - Extra points if this solves a real business problem

2. **Determine your success criteria**
   - Define what "success" looks like for your use case
   - Make it measurable

3. **Create a minimal ground truth dataset**
   - Build a small but representative set of test cases
   - Include edge cases and failure modes

4. **Create a minimal solution using an LLM (or LLMs)**
   - Build your agent or application
   - **Extra points** if you include retrieval steps:
     - Keyword search
     - API tool usage
     - Semantic search (embeddings)

5. **Create an eval harness for the solution**
   - Implement automated evaluation
   - Track metrics over time

**Team Collaboration Tips:**

If working in a group, divide and conquer:
- One person works on the ground truth dataset
- Another on the eval harness
- Another on the agent development
- **Communication is key** — sync regularly!

**Version Tracking:**

Make sure you version:
- Your ground truth dataset
- Your eval harness
- Your agent(s)
- Track improvement over time

You can:
- Build your own tracking system
- Use an external evaluation tool
- Track manually in a spreadsheet

**Mid-Block Presentations (12:30 PM):**

Each group will give a **3-minute presentation** covering:
- Your chosen use case
- Your success criteria
- How you plan on finding/making your ground truth

This is an opportunity to:
- Inspire each other
- Get early feedback and course correction if needed

**After Presentations:**

Return to your teams and continue iterating on your solution:
- Implement feedback from the presentations
- Continue building your agent, ground truth, and eval harness in parallel
- **Track everything**: Document your experiments, decisions, and results
- Test early and often — run your eval harness frequently to catch issues
- Keep versioning your changes so you can measure improvement

## 4. Objectives

- Define task success for agent workflows with programmatic verifiers.
- Build a gold/regression dataset that exposes real failure modes.
- Implement and compare LLM-as-judge and deterministic metrics.
- Run hill-climb experiments (prompt/plan/tool sweeps) and analyze error buckets.
- Track success rate, pass@k, cost, latency, and stability, and present results with a simple leaderboard report.

## 5. Target Audience and Prerequisites

**Audience:** ML/AI engineers, data scientists, MLEs, and solution architects building LLM-based agents.

**Prerequisites:** 
- Comfortable with Python and Git
- Basic familiarity with LLM applications (prompts, APIs, tool calls)
- Nice-to-have: experience with LangChain, LangGraph, AutoGen, or similar frameworks

## 6. Technical Requirements

- Laptop with an up-to-date browser and admin rights

## 7. Trainer

**Yann Stoneman** — Staff Solutions Architect at Cohere.

## 8. Event Information

**Conference:** [Big Data Conference Europe 2025](https://bigdataconference.eu/)  
**Workshop Date:** November 18, 2025 (Pre-conference Workshop Day)  
**Conference Dates:** November 19-21, 2025  
**Location:** Vilnius, Lithuania  
**Venue:** Simbiocity Nova (Workshop) | Multikino (Conference)
