# Recharge Cursor Rules

Cursor rules for Recharge (Affinity portal, notification emails, subscription widget CSS). Use these so AI assistance follows Recharge docs and patterns.

## For teammates: how to use these rules

### Option A – Install into a project (script)

Use this when you want the rules in **one codebase** (e.g. your store or app).

1. Clone this repo (or download it):
   ```bash
   git clone https://github.com/iopa-composable-store/Recharge-Cursor-Rules.git
   ```
2. From the **root of the project** where you want the rules:
   ```bash
   /path/to/Recharge-Cursor-Rules/install-rules.sh
   ```
   Or run from inside the rules repo and pass the project path:
   ```bash
   cd Recharge-Cursor-Rules
   ./install-rules.sh /path/to/your/store-or-app
   ```
3. Rules are copied into that project’s `.cursor/rules/`. Commit that folder so the rest of the team gets the same rules when they pull.

### Option B – Remote rule from GitHub (per project)

Cursor can sync rules directly from this repo so you don’t copy files.

1. In your project, open **Cursor Settings → Rules, Commands**.
2. Under **Project Rules**, click **+ Add Rule** → **Remote Rule (Github)**.
3. Paste: `https://github.com/iopa-composable-store/Recharge-Cursor-Rules`
4. Cursor will pull and keep the rules in sync with the repo.

This applies to the **current project** only. Repeat in each project where you want these rules, or use Team Rules (below) for organization-wide coverage.

---

## For admins: apply rules to all projects for the whole team

To have these rules apply **automatically in every project** for every teammate (no per-project or per-person setup), use **Cursor Team Rules**.

- **Requirement:** Cursor **Team** or **Enterprise** plan.
- **Where:** [Cursor dashboard](https://cursor.com/dashboard?tab=team-content) → Team Rules.
- **How:** Create rules there and paste in the content from this repo (e.g. from each `.mdc` file). You can make rules optional (members can turn them off) or **enforced** (required for everyone).
- **Result:** Rules sync to all team members and apply across all their projects. No install script or per-project Remote Rule needed.

There is no Cursor API to sync Team Rules from this GitHub repo; you add or update them in the dashboard. Keeping this repo as the source of truth and copy-pasting (or re-pasting) into Team Rules when you update is a common approach.

---

## Rules in this repo

| File | Description |
|------|-------------|
| `recharge-affinity-portal.mdc` | Affinity customer portal: custom content slots, CSS, theming |
| `recharge-notification-email-templates.mdc` | Notification email templates: Jinja2 variables, loops, filters |
| `recharge-subscription-widget-css.mdc` | Subscription widget: custom CSS, Shadow DOM, `::part()` |

All use `alwaysApply: false` and a `description`, so Cursor applies them when relevant (e.g. when working on matching files or topics).
