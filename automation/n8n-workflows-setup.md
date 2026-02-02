# n8n WORKFLOWS SETUP
## Автоматизация системы

**Version:** 1.0  
**Date:** February 3, 2026  
**Platform:** n8n cloud (artempolishchuk.app.n8n.cloud)

---

## QUICK START

**Access:** https://artempolishchuk.app.n8n.cloud/  
**Status:** ✅ Account active, ready for workflows

**5 Key Workflows to create:**
1. GitHub → Notion Sync (updates database automatically)
2. Weekly Review Trigger (Sunday 18:00 reminder)
3. Project Completion Auto-Processing (learns from projects)
4. Template Usage Tracking (tracks what works)
5. Monthly AI Analysis (Claude analyzes patterns)

---

## WORKFLOW 1: GITHUB → NOTION SYNC
### Auto-sync templates when they change

**Trigger:** GitHub push to /state-layer/  
**Action:** Update Notion database with new templates  
**Frequency:** Automatic (every commit)

### How to create in n8n:

1. **New Workflow** → Name it "GitHub to Notion Sync"

2. **Add Trigger:**
   - Node 1: "Trigger" 
   - Type: "Webhook"
   - URL: [Copy this URL from n8n - give to GitHub as webhook]
   - Events: "push"

3. **Add Actions:**
   - Node 2: "IF" (check if file is in /state-layer/)
   - Node 3: "GitHub" → Get file content
   - Node 4: "Notion" → Create/Update database entry
   - Node 5: "Log" → Record execution

4. **Setup GitHub webhook:**
   - Repo → Settings → Webhooks
   - Add webhook with n8n URL
   - Events: Push
   - Content type: JSON

5. **Test:**
   - Make small change in /state-layer/ file
   - Commit & push
   - Watch n8n execute workflow ✅

**Complexity:** MEDIUM (HTTP + GitHub + Notion APIs)

---

## WORKFLOW 2: WEEKLY REVIEW TRIGGER
### Sunday 18:00 - Automatic weekly review reminder

**Trigger:** Every Sunday 18:00 (Moscow time)  
**Action:** Create Notion form + send Slack notification  
**Frequency:** Weekly

### How to create:

1. **New Workflow** → Name it "Weekly Review Trigger"

2. **Add Trigger:**
   - Node 1: "Schedule"
   - Type: "Recurring"
   - Frequency: "Every Sunday"
   - Time: "18:00" (Moscow/UTC+3)

3. **Add Actions:**
   - Node 2: "Notion" → Create page from template
     - Template: Weekly Review Template (create it first in Notion)
     - Properties: Week, Status = "Draft"
   - Node 3: "Slack" → Send message (if you have Slack)
     - Channel: #exoskeleton (or DM to Artем)
     - Message: "🔄 Weekly review time! Fill the form below..."
     - Add link to Notion form

4. **Test:**
   - Click "Execute" in n8n
   - Should create Notion entry + send notification ✅

**Complexity:** EASY (schedule + Notion)

---

## WORKFLOW 3: PROJECT COMPLETION AUTO-PROCESSING
### When you finish a project, system learns from it

**Trigger:** Mark project "Complete" in Notion  
**Action:** GitHub update + Claude Code analysis  
**Frequency:** Per project

### How to create:

1. **New Workflow** → Name it "Project Completion Processing"

2. **Add Trigger:**
   - Node 1: "Notion"
   - Trigger: When database entry changes
   - Database: "Current Projects"
   - Filter: Status = "Completed"

3. **Add Actions:**
   - Node 2: "GitHub" → Create new folder in /projects/
   - Node 3: "HTTP" → Trigger Claude Code (webhook)
   - Node 4: "Notion" → Move entry to "Project Archive"
   - Node 5: "Slack" → Notify "Project processed!"

4. **Setup Claude Code trigger:**
   - You'll need webhook URL (I'll provide)
   - This triggers Python script to analyze project

5. **Test:**
   - Create fake project in Notion
   - Mark as "Complete"
   - Should trigger workflow ✅

**Complexity:** MEDIUM-HIGH (HTTP + webhooks)

---

## WORKFLOW 4: TEMPLATE USAGE TRACKING
### Track when templates are used, mark popular ones as "Canon"

**Trigger:** Manual + Claude Project usage  
**Action:** Increment counter, mark as Canon if 3+ uses  
**Frequency:** Per template per use

### How to create:

1. **New Workflow** → Name it "Template Usage Tracking"

2. **Add Trigger:**
   - Node 1: "Webhook" (manual trigger from Claude Project)
   - Data: Template name, date used

3. **Add Actions:**
   - Node 2: "Notion" → Find template entry
   - Node 3: "Notion" → Increment usage counter
   - Node 4: "IF" (check if usage >= 3)
   - Node 5: "Notion" → Update status to "Canon"
   - Node 6: "Log" → Record

4. **Manual operation:**
   - When using template, copy webhook link
   - Click it → counter increments
   - At 3+ uses → automatically marked Canon ✅

**Complexity:** MEDIUM (Notion queries + conditionals)

---

## WORKFLOW 5: MONTHLY AI ANALYSIS
### 1st of month, Claude analyzes all projects from last month

**Trigger:** 1st of month at 09:00 (Moscow time)  
**Action:** Claude Code analyzes, creates report  
**Frequency:** Monthly

### How to create:

1. **New Workflow** → Name it "Monthly AI Analysis"

2. **Add Trigger:**
   - Node 1: "Schedule"
   - Frequency: "Monthly"
   - Date: "1st"
   - Time: "09:00"

3. **Add Actions:**
   - Node 2: "Notion" → Get all projects from last month
   - Node 3: "HTTP" → Trigger Claude Code analysis
     - Data: Project list, metrics, patterns
   - Node 4: "GitHub" → Create monthly report file
   - Node 5: "Notion" → Create "Monthly Report" entry
   - Node 6: "Slack" → Send summary to you

4. **Claude Code does:**
   - Analyzes all projects
   - Finds patterns ("80% were Market Entry decisions")
   - Recommendations ("Maybe add Market Entry template?")
   - Metrics ("Average project time: 5 days")

5. **Test:**
   - Click "Execute" (or wait for 1st of month)
   - Should create report ✅

**Complexity:** HIGH (Claude API + data processing)

---

## IMPLEMENTATION ORDER

### Week 1 (this week):
1. ✅ Workflow 1: GitHub → Notion (test GitHub integration)
2. ✅ Workflow 2: Weekly Review (easy test)

### Week 2:
3. ✅ Workflow 3: Project Completion (needs Claude Code)
4. ✅ Workflow 4: Template Tracking (manual workflow)

### Week 3:
5. ✅ Workflow 5: Monthly Analysis (auto runs monthly)

---

## CREDENTIALS TO SETUP IN n8n

Before creating workflows, add these credentials:

### 1. GitHub
- Token: [Your GitHub Personal Access Token]
- Repository: artemdali21-ship-it/exoskeleton-v2-artem
- Permissions needed: repo, workflow, write:repo_hooks

### 2. Notion
- API Token: [Your Notion API Key]
- Database IDs: [URLs of your databases]

### 3. Claude API (for Workflow 5)
- API Key: [Your Claude API key]
- Model: claude-opus-4-5-20251101

### 4. Slack (optional, for notifications)
- Bot Token: [If you have Slack workspace]
- Or skip this, use email instead

### 5. Email (optional, for notifications)
- Gmail or other email service
- For notifying you when workflows execute

---

## TESTING EACH WORKFLOW

**After creating each workflow:**

1. Click "Test" button in n8n
2. Watch execution in real-time
3. Check logs for errors
4. Verify result in Notion/GitHub
5. If error → fix → test again
6. When working → click "Activate" ✅

---

## MONITORING

**Where to see workflow executions:**
- n8n Dashboard → "Executions" tab
- Shows every run (success, failed, duration, data)

**Set alerts for failures:**
- n8n → Settings → Execution alerts
- Email me if workflow fails (optional)

---

## COST NOTES

**n8n Cloud ($100/month plan):**
- 10,000 executions/month included
- Each workflow run = 1 execution

**Example usage:**
- Workflow 1 (GitHub sync): ~50 runs/month (1-2 per day) = 50 executions
- Workflow 2 (Weekly): 4 runs/month = 4 executions
- Workflow 3 (Projects): ~20 runs/month = 20 executions
- Workflow 4 (Templates): ~100 runs/month = 100 executions
- Workflow 5 (Monthly): 1 run/month = 1 execution
- **Total: ~175 executions/month** ✅ (well under 10,000)

So $100/month is plenty!

---

## NEXT STEPS

1. ✅ GitHub & Notion credentials added to n8n
2. ✅ Create Workflow 1 (GitHub sync)
3. ✅ Test Workflow 1
4. ✅ Create Workflow 2 (Weekly Review)
5. ✅ Test Workflow 2
6. 🔄 We'll create Workflows 3-5 as we go

---

## SUPPORT

**If workflow fails:**
1. Check n8n execution logs (red = error)
2. Common issues:
   - Credentials wrong → re-authenticate
   - Database ID wrong → copy from Notion URL
   - Webhook not configured → setup in GitHub
   - Syntax error → check JSON format

**Questions?** Ask me in Claude Project!

---

**Last updated:** February 3, 2026  
**Next review:** After first week of execution
