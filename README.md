# Recharge Cursor Rules

Cursor rules for Recharge (Affinity portal, bundles, notification emails, subscription widget CSS). Use these so AI assistance follows Recharge docs and patterns.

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

## Rules in this repo

| File | Description |
|------|-------------|
| `recharge-affinity-portal.mdc` | Affinity customer portal: custom content slots, CSS, theming |
| `recharge-bundles-widget.mdc` | Bundles 2.0 & custom bundle widgets: API choice, cart flow, CSS/JS hooks, translation overrides |
| `recharge-notification-email-templates.mdc` | Notification email templates: Jinja2 variables, loops, filters |
| `recharge-subscription-widget-css.mdc` | Subscription widget: custom CSS, Shadow DOM, `::part()` |

All use `alwaysApply: false` and a `description`, so Cursor applies them when relevant (e.g. when working on matching files or topics).
