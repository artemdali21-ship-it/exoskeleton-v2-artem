# EXOSKELETON v2.0
## Personal Decision & Communication Engine

**Author:** Артем Полищук  
**Version:** 2.0  
**Status:** LIVE 🚀  
**Last Updated:** February 3, 2026

---

## WHAT IS THIS?

Exoskeleton v2.0 is a **strategic decision-making system** that combines:
- 📚 **Proven Methodologies** (20 years of consulting)
- 🤖 **AI Orchestration** (Claude, Perplexity, NotebookLM)
- ⚙️ **Automation Workflows** (n8n)
- 🏗️ **IP Library** (templates, frameworks, prompts)
- 📊 **Version Control** (Git + documentation)

**Goal:** Transform chaos into structure for high-value clients in 5-10 days instead of 3 weeks.

---

## QUICK FACTS

```
Services Offered:
├─ ATOMS (2-4h, ₽100-150K): Quick memos, analysis, competitive intel
├─ MOLECULES (5-10d, ₽300-500K): Decision Packs, Pitch Decks, Financial Models
└─ FLAGSHIPS (1-3m, ₽1-3M): Fractional Director role, Transformations

Typical Client:
├─ CEO in crisis needing decision
├─ Founder raising capital
├─ CFO planning quarterly
├─ Large enterprise doing strategy

Key Metrics:
├─ Time to delivery: 5 days (Decision Pack)
├─ Client satisfaction: 90%+
├─ Margin: 70-80%
└─ Scalability: 1 person → 50+ projects/year

Technologies:
├─ Claude API for analysis
├─ GitHub for version control
├─ Notion for databases
├─ n8n for workflow automation
└─ Custom Python scripts for processing
```

---

## STRUCTURE

```
exoskeleton-v2-artem/
│
├── README.md (you are here)
├── .gitignore
│
├── control-plane/
│   ├── philosophy/
│   │   ├── principles.md (7 core principles)
│   │   ├── approaches.md (5 working methods)
│   │   └── lenses.md (4 thinking frameworks)
│   │
│   └── governance/
│       ├── client-qualification.md (who we work with)
│       ├── revenue-targets.md (monthly targets)
│       ├── tool-configuration.md (what tools, why)
│       └── pivot-rules.md (when we change direction)
│
├── state-layer/
│   ├── ip-library/
│   │   ├── templates/
│   │   │   ├── decision-pack-template.md
│   │   │   ├── executive-memo-template.md
│   │   │   ├── pitch-deck-template.md
│   │   │   ├── financial-model-template.xlsx
│   │   │   └── board-report-template.md
│   │   │
│   │   ├── frameworks/
│   │   │   ├── problem-solution-action.md
│   │   │   ├── raci-ai.md
│   │   │   ├── swot-playbook.md
│   │   │   └── unit-economics-canvas.md
│   │   │
│   │   ├── prompts/
│   │   │   ├── system-prompt-identity.txt
│   │   │   ├── prompt-decision-pack.md
│   │   │   └── prompt-analysis.md
│   │   │
│   │   └── canonized-structures/ (proven examples)
│   │
│   ├── project-archive/ (all past projects)
│   │   ├── gesc.md
│   │   ├── laboratory-abc.md
│   │   ├── tactis.md
│   │   └── [others]
│   │
│   ├── process-optimizations/ (what we learned)
│   │   └── [process improvements, speed optimizations]
│   │
│   └── client-intelligence/ (patterns observed)
│       └── [client segments, what works, what doesn't]
│
├── automation/
│   ├── n8n-workflows.json (5 key workflows)
│   │   ├── Workflow 1: GitHub → Notion sync
│   │   ├── Workflow 2: Weekly Review trigger
│   │   ├── Workflow 3: Project completion auto-processing
│   │   ├── Workflow 4: Template usage tracking
│   │   └── Workflow 5: Monthly AI analysis
│   │
│   └── claude-code-scripts/ (Python for auto-improvement)
│       ├── analyze-project.py
│       ├── extract-components.py
│       ├── validate-template.py
│       └── update-library.py
│
├── .github/
│   └── workflows/
│       └── auto-sync-notion.yml (GitHub Actions)
│
├── docs/
│   ├── ARCHITECTURE.md (how it all fits together)
│   ├── WORKFLOW.md (day-to-day operations)
│   ├── DEPLOYMENT.md (how to set up)
│   └── TROUBLESHOOTING.md (FAQ + fixes)
│
└── logs/ (execution history, audits)
    └── [n8n execution logs, Claude Code runs, etc]
```

---

## HOW IT WORKS (SIMPLIFIED)

```
CLIENT ENGAGEMENT:

1. INTAKE (client calls)
   └─ "We need to decide on X"

2. DISCOVERY (interview 60 min)
   └─ Understand context, constraints, goals

3. STRATEGY SESSION (Claude + Artем, 2-3 hours)
   ├─ Load Claude Project (all context, frameworks, examples)
   ├─ Claude generates 3+ options
   └─ Artем validates (trust but verify)

4. PRODUCTION (packing, 1-2 hours)
   ├─ Template from IP Library
   ├─ Slides from Google Slides API
   ├─ PDF generation
   └─ Notion entry created

5. DELIVERY (client gets answer)
   ├─ Executive Summary (1 page)
   ├─ Decision Table (options compared)
   ├─ Slides (presentation)
   └─ Next steps (concrete actions)

6. AUTO-PROCESSING (system learns)
   ├─ n8n trigger → GitHub update
   ├─ Claude Code analyzes project
   ├─ Extract components → IP Library
   ├─ Update templates based on learnings
   └─ Notion databases update automatically


TOTAL TIME: 
├─ Interview: 1h
├─ Analysis: 2-3h
├─ Production: 1-2h
├─ Delivery: 1h
└─ TOTAL: 5-7 hours (instead of 20-40 hours traditional consulting)
```

---

## AUTOMATION FLOWS

### Workflow 1: GitHub → Notion Sync
```
When: File changes in /state-layer/
Then:
├─ Read markdown
├─ Parse metadata
└─ Update Notion database
Result: Templates always in sync
```

### Workflow 2: Weekly Review
```
When: Every Sunday 18:00 (Moscow time)
Then:
├─ Send reminder (Slack/email)
├─ Create Notion form
└─ Log audit trail
Result: Consistent weekly reflection
```

### Workflow 3: Project Completion
```
When: Mark project "Complete" in Notion
Then:
├─ Create GitHub folder
├─ Trigger Claude Code analysis
├─ Extract reusable components
├─ Update IP Library
├─ Send notification
Result: System learns from every project
```

### Workflows 4-5
See /automation/n8n-workflows.json for details

---

## QUICK START

### Prerequisites
- GitHub account (this repo)
- Notion workspace
- Claude API key
- n8n account (cloud or self-hosted)
- Python 3.8+

### Setup (15 minutes)

1. Clone this repo
```bash
git clone https://github.com/artemdali21-ship-it/exoskeleton-v2-artem.git
cd exoskeleton-v2-artem
```

2. Read the docs
```bash
cat docs/DEPLOYMENT.md  # Setup instructions
cat docs/ARCHITECTURE.md  # How it works
```

3. Configure tools
```bash
# GitHub: Already done (this repo)
# Notion: See docs/DEPLOYMENT.md
# Claude Project: See docs/DEPLOYMENT.md
# n8n: See docs/DEPLOYMENT.md
```

4. Import workflows
```bash
# In n8n:
# Settings → Import from JSON
# Paste content from automation/n8n-workflows.json
# Connect credentials (GitHub, Notion, Claude API)
# Test each workflow
```

5. Test the system
```bash
# Make a test file in /state-layer/
# Should sync to Notion automatically
# Should appear in Claude Project
```

---

## CLAUDE PROJECT SETUP

This repo is designed to work with **Claude Projects** (Claude.ai).

Files to upload to Claude Project:
- /control-plane/philosophy/* (all principle files)
- /state-layer/ip-library/templates/* (all templates)
- /state-layer/ip-library/frameworks/* (all frameworks)
- /state-layer/ip-library/prompts/* (all prompts)
- /state-layer/project-archive/* (examples)

System Prompt:
See `/control-plane/philosophy/system-prompt.txt`

Result: Claude becomes your strategic partner with full context.

---

## KEY METRICS & MONITORING

### Weekly
- Revenue pipeline
- Projects in progress
- n8n workflow execution logs
- Claude API usage

### Monthly
- Revenue actual vs target
- Client satisfaction
- Template usage patterns
- System improvements
- Performance metrics

See `/logs/` directory for execution history.

---

## FILES TO READ FIRST

**In order:**

1. `control-plane/philosophy/principles.md` - Why we do what we do
2. `control-plane/philosophy/approaches.md` - How we work
3. `control-plane/governance/client-qualification.md` - Who we work with
4. `docs/ARCHITECTURE.md` - Technical overview
5. `docs/WORKFLOW.md` - Day-to-day operations
6. `automation/n8n-workflows.json` - Automation setup

---

## ROADMAP

### February 2026
- ✅ System documentation complete
- ✅ First project delivered
- 🔄 n8n workflows tested
- 📍 Target: ₽500K revenue

### March 2026
- 🎯 Add Pitch Deck template
- 🎯 Add Financial Model template
- 🎯 Close first fractional client
- 📍 Target: ₽700K+ revenue

### April-May 2026
- 🎯 Scale to 3-4 fractional clients
- 🎯 Optimize process (faster delivery)
- 🎯 Launch product research (SaaS potential)
- 📍 Target: ₽1M+ monthly revenue

### 2027
- 🎯 Product launch (AI Researcher SaaS)
- 🎯 Team building (if needed)
- 🎯 $300M exit plan execution

---

## PRINCIPLES (TLDR)

1. **Meaning → Form** (understand before structure)
2. **Clarity → Speed** (ясность важнее скорости)
3. **Honest with self** (еженедельная рефлексия)
4. **Quality no compromise** (8/10 minimum)
5. **Think in scale** ($300M mindset from day 1)
6. **Parallel tracks** (80% cash + 20% product)
7. **Preserve self** (no burnout, meditation, retreats)

---

## CONTACT & UPDATES

**Repository:** https://github.com/artemdali21-ship-it/exoskeleton-v2-artem  
**Author:** Артем Полищук  
**Email:** [your email]  
**Version History:** See git commits

---

## LICENSE

Proprietary. All rights reserved. Not for distribution.
(This system is Артем's intellectual property and competitive advantage.)

---

## STATUS

✅ **LIVE & OPERATIONAL**

- Control Plane: Complete
- State Layer: 80% (growing)
- Automation: 60% (being optimized)
- Claude Project: Live
- First projects: Delivered

Next: Scale to ₽1.5M+/month by May 2026.

---

**Last updated:** February 3, 2026  
**Next review:** February 10, 2026 (after first full week)
