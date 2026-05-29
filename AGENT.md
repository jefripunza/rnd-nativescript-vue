# 🤖 Active Agent Directive & Context Manual

Welcome, Agent. This repository contains a mobile-focused e-commerce application powered by **NativeScript-Vue** and optimized with custom **AI Agent Skills and Rules**. 

Before executing any commands, modifying files, or designing features, you **MUST** read, understand, and strictly adhere to this manual.

---

## 📂 1. Workspace Structure & Agent Configuration

This project's agent tools and skills are located within the `myCommerce/.agents/` folder (or `.agents/` relative to the `myCommerce` root). You must locate, load, and follow the specialized behaviors defined here:

*   **Custom Rules**: Located in `.agents/rules/`
    *   [antigravity-rtk-rules.md](file:///Users/jefripunza/Documents/Projects/RnD/vue-nativescript-e-commerce/myCommerce/.agents/rules/antigravity-rtk-rules.md) — The CLI command proxy requirements.
*   **Custom Skills**: Located in `.agents/skills/`
    *   [ui-ux-pro-max](file:///Users/jefripunza/Documents/Projects/RnD/vue-nativescript-e-commerce/myCommerce/.agents/skills/ui-ux-pro-max/SKILL.md) — Custom UI/UX design intelligence database and helper scripts.
    *   [vue-best-practices](file:///Users/jefripunza/Documents/Projects/RnD/vue-nativescript-e-commerce/myCommerce/.agents/skills/vue-best-practices/SKILL.md) — Base Vue guidelines (Composition API, setups, composables).

---

## ⚡ 2. Strict CLI Command Wrapper Rule: Always Use `rtk`

To optimize token consumption, reduce LLM context clutter, and filter verbose outputs by 60-90%, **every single terminal execution** (including git, npm, python, nativescript, etc.) must be prefixed with `rtk` (Rust Token Killer).

> [!IMPORTANT]
> **NEVER run raw shell commands directly.** Always prepend `rtk` to your terminal actions inside the `myCommerce` directory.

### 📝 Command Reference:

| Intent | Raw Command (❌ AVOID) | RTK Wrapper Command (✅ ALWAYS USE) |
| :--- | :--- | :--- |
| **Check Git Status** | `git status` | `rtk git status` |
| **Run iOS App** | `ns run ios` | `rtk ns run ios` |
| **Run Android App** | `ns run android` | `rtk ns run android` |
| **Install Packages** | `npm install` | `rtk npm install` |
| **Search Code** | `grep "Pattern" app/` | `rtk grep "Pattern" app/` |
| **Find Design Guidelines** | `python3 .../search.py` | `rtk python3 .agents/skills/ui-ux-pro-max/scripts/search.py ...` |

> [!TIP]
> Use `rtk gain` to view your token savings, or `rtk discover` to find missed opportunities.

---

## 🎨 3. Strict Design Workflow Rule: Use `ui-ux-pro-max`

For any visual updates, screen creations, card styles, component formatting, or user flows, you **MUST** run and consult the `ui-ux-pro-max` design intelligence skill first.

### ⚙️ Design Workflow Checklist:

1.  **Generate Design System**:
    Start by creating or referencing the Design System using the search script with `--design-system` and `--persist`:
    ```bash
    rtk python3 .agents/skills/ui-ux-pro-max/scripts/search.py "e-commerce product catalog minimalist dark" --design-system -p "MyCommerce" --persist
    ```
    This creates `design-system/MASTER.md` as the global visual single-source-of-truth.
2.  **Use Page-Specific Overrides**:
    For specific pages (e.g. `Home` or `Cart`), generate hierarchical override configs:
    ```bash
    rtk python3 .agents/skills/ui-ux-pro-max/scripts/search.py "shopping cart item list" --design-system -p "MyCommerce" --persist --page "cart"
    ```
3.  **Detailed UX & Style Searches**:
    Query custom categories if you need specific guidance:
    ```bash
    rtk python3 .agents/skills/ui-ux-pro-max/scripts/search.py "animation accessibility" --domain ux
    ```

---

## 📱 4. Strict NativeScript-Vue (Mobile vs Web) Rules

This application is built for mobile devices utilizing **NativeScript-Vue**. It is **not** a standard web application. Code structures and elements differ completely from standard web Vue.

> [!WARNING]
> **NEVER import standard `vue` alone.** All core rendering and component systems must import from `"nativescript-vue"`.
> **NEVER use standard HTML web tags** (`div`, `span`, `p`, `button`, etc.). Mobile relies entirely on native layouts and elements.

### 🚫 Incorrect vs. ✅ Correct Imports:
```typescript
// ❌ CRITICAL FAILURE - DO NOT DO THIS
import { createApp } from 'vue'; 

// ✅ CORRECT MOBILE APPLICATION IMPORT
import { createApp } from 'nativescript-vue';
```

### 🧱 Element Map: Web vs. NativeScript-Vue Mobile:

Use this quick-reference table to adapt standard Vue designs to native mobile elements:

| Standard Web Vue Element (❌ DO NOT USE) | NativeScript-Vue Element (✅ MUST USE) | Description / Notes |
| :--- | :--- | :--- |
| `<div>` | `<StackLayout>` | Stack elements vertically or horizontally. |
| `<div>` | `<GridLayout>` | Powerhouse for rows & columns layout configurations. |
| `<div>` | `<FlexboxLayout>` | Flexbox equivalent layout. |
| `<span>`, `<p>`, `<h1>` - `<h6>` | `<Label>` | Use to display static/dynamic text. Use CSS for size/weight. |
| `<button>` | `<Button>` | Native button triggers. |
| `<img>` | `<Image>` | Displays icons or images (use `src` attribute). |
| `<input type="text">` | `<TextField>` | Single line user input field. |
| `<textarea>` | `<TextView>` | Multi-line text input field. |
| `<a>`, `<router-link>` | Navigation Functions | Use NativeScript navigation APIs (e.g. `navigate`). |

### 🛠️ Key Mobile Coding Guidelines:

*   **Responsive Margins & Padding**: Mobile screen dimensions vary drastically (iPhone SE to iPad). Ensure proper flexible layouts using relative column/row sizes (`*` and `auto`) instead of fixed pixel heights/widths on parent layout containers.
*   **Accessibility & Touch Targets**: Tapping targets (buttons, links, interactable cards) must be at least `48x48 dp` to ensure standard thumb-tapping usability.
*   **Safe Area Handling**: Ensure layouts do not overlap with the camera notches, battery indicators, or bottom system swipe bars on iOS and Android. Use margin or native layout properties as appropriate.
*   **CSS in NativeScript**: Remember that NativeScript uses a subset of CSS. Standard properties like `display: grid`, `float`, or complex CSS Grid setups are **not** supported natively. Use `<GridLayout>` and its rows/columns parameters directly in the templates instead.

---

## 🔄 5. Final Checklist for Agents

Before completing your tasks and marking them as done, verify:
*   [ ] Every single CLI command executed was prefixed with `rtk`.
*   [ ] No imports from `'vue'` alone exist in any added or modified code.
*   [ ] The `ui-ux-pro-max` design intelligence system was run to justify UI patterns.
*   [ ] Standard HTML tags like `div`, `span`, and `p` are completely avoided in `.vue` files.
