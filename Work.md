Prompt: Build HSO-Branded Fluent 2 Demo Website
Context
You have a CSS component library (fluent-components.css) that implements the full Fluent 2 Design System as pure CSS classes — no React, no Web Components, just HTML + CSS. It includes ~30 components: Nav, Button, Card, TabList, AppBar, Badge, Breadcrumb, Checkbox, Input, SearchBox, Avatar, Persona, Dropdown, Switch, ListItem, DataGrid, Dialog, StatCard, TextArea, PageHeader, and layout helpers (dashboard grid, stats grid).
The library uses Fluent 2 token naming (--colorBrandBackground, --colorNeutralForeground1, etc.) defined in :root. Your job is to override those tokens with HSO brand colors and build a multi-page sample website that demonstrates as many components and page layout patterns as possible, simulating a realistic D365 Finance & Operations application.
HSO Brand Colors
Token
Hex
Usage
HSO Blue
#079FC3
Primary brand / interactive — buttons, links, focus, selected indicators, badges
HSO Blue Hover
#068AAB
Hover state
HSO Blue Pressed
#057693
Pressed/active state
HSO Blue Light
#E6F5FA
Selected nav bg, light brand surfaces, brand badge bg
HSO Blue Muted
#7CCFE3
Lighter brand stroke, secondary brand accent
HSO Navy
#00395F
Dark surfaces — sidebar background, dark header areas
Navy Deep
#00253D
Deepest overlays, footer
Navy Mid
#0D4D78
Cards on dark backgrounds, sidebar hover
Navy Light
#1A6189
Secondary dark elements
HSO Orange
#E8792B
Warm accent — used VERY sparingly (link hover underlines, optional highlight badges only)
Orange Light
#FDF1E8
Orange badge background
Surface
#F5F7FB
Page background (cool blue-tinted off-white from hso.com)
Surface Raised
#FFFFFF
Cards, panels, inputs
Surface Sunken
#EDF0F7
Inset areas, table headers
Surface Hover
#EAEDF5
Row/item hover states
Neutral Scale (blue-tinted, NOT pure gray)
Purpose
Hex
Primary text
#2D3039
Secondary text / icons
#545B6E
Tertiary text
#6B7185
Placeholder text
#A4AAB9
Disabled text
#C2C7D3
Default border
#C2C7D3
Light border
#DBE0EA
Subtlest border
#EAEDF5
Accessible border
#878EA1
Shadows — use navy-tinted rgba instead of pure black
rgba(0, 57, 95, opacity) instead of rgba(0, 0, 0, opacity)
Semantic Colors
Status
Background
Foreground
Border
Success
#E8F5EB
#1B7A34
#93D4A0
Warning
#FDF5E3
#9A6D0F
#F5D98A
Danger
#FBEAEC
#B82837
#F0A0A8
Info
#E6F5FA
#079FC3
#7CCFE3
Fluent 2 Token Override Map
Override these :root tokens to re-theme the entire component library. The component CSS references these tokens — changing them cascades everywhere.
:root {
  /* Brand — maps to primary buttons, selected states, links, toggles */
  --colorBrandBackground: #079FC3;
  --colorBrandBackgroundHover: #068AAB;
  --colorBrandBackgroundPressed: #057693;
  --colorBrandBackground2: #E6F5FA;          /* nav selected bg, light brand surface */
  --colorBrandBackground2Hover: #D4EEF5;
  --colorBrandBackground2Pressed: #B8E3EF;
  --colorBrandForeground1: #079FC3;          /* brand-colored text */
  --colorBrandForeground2: #068AAB;
  --colorBrandForeground2Hover: #057693;
  --colorBrandForeground2Pressed: #046A85;
  --colorBrandForegroundLink: #079FC3;
  --colorBrandForegroundLinkHover: #068AAB;
  --colorBrandForegroundLinkPressed: #057693;
  --colorBrandStroke1: #079FC3;
  --colorBrandStroke1Hover: #068AAB;
  --colorBrandStroke1Pressed: #057693;
  --colorBrandStroke2: #7CCFE3;

  /* Compound Brand — selection indicators, focus underlines, switch checked */
  --colorCompoundBrandForeground1: #079FC3;
  --colorCompoundBrandBackground: #079FC3;
  --colorCompoundBrandStroke: #079FC3;

  /* Neutral Backgrounds — blue-tinted surface system */
  --colorNeutralBackground1: #FFFFFF;        /* cards, panels, inputs */
  --colorNeutralBackground1Hover: #F5F7FB;
  --colorNeutralBackground1Pressed: #EDF0F7;
  --colorNeutralBackground2: #F5F7FB;        /* page background */
  --colorNeutralBackground3: #EDF0F7;        /* sunken/inset areas */
  --colorNeutralBackground3Hover: #EAEDF5;
  --colorNeutralBackground3Pressed: #DBE0EA;
  --colorNeutralBackground4: #EAEDF5;
  --colorNeutralBackground4Hover: #F5F7FB;
  --colorNeutralBackground4Pressed: #EDF0F7;
  --colorNeutralBackground5: #545B6E;
  --colorNeutralBackgroundDisabled: #EAEDF5;

  /* Neutral Foregrounds — blue-tinted text */
  --colorNeutralForeground1: #2D3039;
  --colorNeutralForeground1Hover: #2D3039;
  --colorNeutralForeground1Pressed: #1D1F27;
  --colorNeutralForeground2: #545B6E;
  --colorNeutralForeground2Hover: #2D3039;
  --colorNeutralForeground2Pressed: #1D1F27;
  --colorNeutralForeground3: #6B7185;
  --colorNeutralForeground4: #A4AAB9;
  --colorNeutralForegroundDisabled: #C2C7D3;
  --colorNeutralForegroundOnBrand: #FFFFFF;

  /* Neutral Strokes — borders */
  --colorNeutralStroke1: #C2C7D3;
  --colorNeutralStroke1Hover: #A4AAB9;
  --colorNeutralStroke1Pressed: #878EA1;
  --colorNeutralStroke2: #DBE0EA;
  --colorNeutralStroke3: #EAEDF5;
  --colorNeutralStrokeAccessible: #878EA1;
  --colorNeutralStrokeAccessibleHover: #6B7185;
  --colorNeutralStrokeAccessiblePressed: #545B6E;
  --colorNeutralStrokeDisabled: #DBE0EA;

  /* Subtle — ghost buttons, nav hover, menu items */
  --colorSubtleBackground: transparent;
  --colorSubtleBackgroundHover: #EAEDF5;
  --colorSubtleBackgroundPressed: #DBE0EA;
  --colorSubtleBackgroundSelected: #E6F5FA;

  /* Focus */
  --colorStrokeFocus1: #FFFFFF;
  --colorStrokeFocus2: #1D1F27;

  /* Transparent */
  --colorTransparentBackground: transparent;
  --colorTransparentStroke: transparent;
  --colorTransparentStrokeInteractive: transparent;

  /* Semantic palettes */
  --colorPaletteGreenBackground1: #E8F5EB;
  --colorPaletteGreenBackground3: #28A745;
  --colorPaletteGreenForeground1: #1B7A34;
  --colorPaletteGreenForeground2: #1B7A34;
  --colorPaletteGreenBorder2: #93D4A0;
  --colorPaletteDarkOrangeBackground1: #FDF5E3;
  --colorPaletteDarkOrangeBackground3: #E8A317;
  --colorPaletteDarkOrangeForeground1: #9A6D0F;
  --colorPaletteDarkOrangeForeground2: #9A6D0F;
  --colorPaletteDarkOrangeBorder2: #F5D98A;
  --colorPaletteRedBackground1: #FBEAEC;
  --colorPaletteRedBackground3: #DC3545;
  --colorPaletteRedForeground1: #B82837;
  --colorPaletteRedForeground2: #B82837;
  --colorPaletteRedBorder2: #F0A0A8;
  --colorPaletteBlueBorderBackground1: #E6F5FA;
  --colorPaletteBlueBorderBackground2: #079FC3;
  --colorPaletteBlueBorderForeground2: #057693;
  --colorPaletteBlueBorderBorder2: #7CCFE3;

  /* Shadows — navy-tinted */
  --shadow2: 0px 0.3px 0.9px rgba(0,57,95,0.04), 0px 1.6px 3.6px rgba(0,57,95,0.04);
  --shadow4: 0px 0.6px 1.8px rgba(0,57,95,0.05), 0px 3.2px 7.2px rgba(0,57,95,0.05);
  --shadow8: 0px 1.2px 3.6px rgba(0,57,95,0.06), 0px 6.4px 14.4px rgba(0,57,95,0.06);
  --shadow16: 0px 2.4px 7.2px rgba(0,57,95,0.08), 0px 12.8px 28.8px rgba(0,57,95,0.08);

  /* Gap-fill: referenced but not defined in base */
  --colorNeutralForeground2Link: #545B6E;
  --colorNeutralForeground2LinkHover: #2D3039;
  --colorNeutralForeground2LinkPressed: #1D1F27;
  --colorNeutralForegroundInvertedLink: #FFFFFF;
  --fontSizeHero600: 24px;
  --lineHeightHero600: 32px;
}
What to Build
Build a single-file HTML app (inline <style> for overrides + custom layout, reference fluent-components.css as external stylesheet) that simulates a D365 Finance & Operations console. It should be a multi-page SPA with JavaScript-based page switching.
App Shell
Sidebar: HSO Navy (#00395F) background, brand logo area, nav items using custom sidebar styles (not the .fluent-nav classes — those are designed for white/light backgrounds). Active item has left border indicator in #079FC3 and slightly lighter background rgba(7,159,195,0.15). User profile section at bottom.
Top bar: White background, breadcrumb trail, search button, notification icon.
Content area: #F5F7FB background, scrollable, 24px padding.
Pages to Build (aim for 6+)
1. Dashboard — Executive overview layout
Row of 4 stat-card components with different accent colors (blue, green, orange, red) showing KPIs like revenue, transactions posted, pending approvals, error count. Each has a value, change indicator (up/down badge), and label.
Wide chart card + narrow activity feed card side-by-side using dashboard-row / dashboard-card-wide / dashboard-card-fixed classes.
Second row of 3 equal chart cards using dashboard-card-third.
Activity feed with color-coded dots (green=posted, blue=submitted, orange=warning, red=error).
2. Transactions — Data grid page
page-header with title, description, and action buttons (Filter, Export, New Entry).
Card containing: toolbar row with fluent-searchbox, filter badges (fluent-badge), row count label.
fluent-datagrid with header row and 10-12 data rows. Columns: Journal #, Entity, Description, Amount, Date, Status. Use monospace font for IDs and amounts. Status column uses colored badges (Posted=green, Pending=yellow, Error=red, Reviewing=blue).
Pagination bar at bottom.
3. Customers — Card grid / persona layout
Grid of fluent-card fluent-card-filled fluent-card-selectable cards, each showing a customer with avatar circle (initials + brand color), name, ID (monospace), location, balance, and status badge.
Use grid-template-columns: repeat(auto-fill, minmax(340px, 1fr)).
4. Journal Entry — Form page
page-header with Save Draft / Post Journal buttons.
Card with form sections: Header Details (journal name, number, legal entity dropdown, posting date, description textarea) using fluent-field, fluent-label, fluent-input-wrapper, fluent-dropdown, fluent-textarea-wrapper.
Voucher Lines section: inline fluent-datagrid with columns for line #, Account, Description, Debit, Credit, Department.
Summary footer showing total debit/credit and "Balanced ✓" badge.
5. Reports — Mixed layout
3 stat cards showing financial KPIs (Net Revenue, Gross Margin, DSO).
Wide card for Trial Balance with summary/detail toggle buttons.
Grid of available report cards (Trial Balance, Income Statement, Balance Sheet, Cash Flow, AP Aging, AR Aging, Budget vs Actual, Consolidation).
6. Settings — Form + toggle layout
Two-column grid of cards.
Left card: toggle switches (fluent-switch) for preferences (Dark Mode, Compact Mode, Notifications, etc.) in a settings row pattern (label + description on left, switch on right).
Right card: form inputs and dropdowns for default values (Legal Entity, Journal Name, Department, Number Sequence, Grid Page Size, Date Format).
Component Class Reference
Use these exact CSS classes from the library:
Component
Key Classes
Button
.fluent-button .fluent-button-{small,medium,large} .appearance-{primary,outline,subtle}
Card
.fluent-card .fluent-card-{filled,outline,subtle} .fluent-card-selectable
Badge
.fluent-badge .fluent-badge-{small,medium} .appearance-{filled,tint}
Input
.fluent-field > .fluent-label + .fluent-input-wrapper.style-outline.size-medium > input.fluent-input
Textarea
.fluent-textarea-wrapper.style-outline > textarea.fluent-textarea
Dropdown
.fluent-dropdown.size-medium.appearance-outline > button.fluent-dropdown-button > span.fluent-dropdown-text + span.fluent-dropdown-chevron
SearchBox
.fluent-searchbox.style-outline.size-medium > .fluent-searchbox-icon + input.fluent-searchbox-input
Switch
.fluent-switch-wrapper > .fluent-switch > .fluent-switch-track > .fluent-switch-thumb (add .checked class for on state)
DataGrid
.fluent-datagrid > .fluent-datagrid-header > .fluent-datagrid-row > .fluent-datagrid-header-cell.fluent-datagrid-cell-small > .fluent-datagrid-cell-content-container > .fluent-datagrid-header-cell-text
DataGrid body
.fluent-datagrid-body > .fluent-datagrid-row > .fluent-datagrid-cell.fluent-datagrid-cell-small > .fluent-datagrid-cell-content-container
Stat Card
.stat-card > .stat-card-header > .stat-card-icon + content div. Use --stat-accent-color, --stat-icon-bg, --stat-icon-color CSS vars for accent.
Page Header
.page-header > .page-header-row > .page-header-content > h1.page-title + p.page-subtitle and .page-header-actions
Dashboard
.dashboard-container > .dashboard-row > .dashboard-card-container.dashboard-card-{wide,fixed,third} > .fluent-card
Stats Grid
.stats-grid with grid-template-columns: repeat(N, 1fr)
Design Rules
Blue is primary, orange is barely used. Orange appears only as a stat card accent color and warm badge — never as button or link color.
All neutrals are blue-tinted, not pure gray. The #F5F7FB surface, #EDF0F7 sunken, #2D3039 text — they all carry a subtle cool-blue undertone.
Sidebar is navy, not white. The sidebar is a dark branded surface, not using the standard .fluent-nav light-mode pattern.
Monospace for codes and amounts — journal IDs, account numbers, and currency amounts use var(--fontFamilyMonospace).
Realistic D365 data — use proper GL account numbers (4-digit-3-digit), legal entity codes (USMF, DEMF, GBMF), journal naming conventions (JV-YYYYMMDD-NNN), and multi-currency amounts.
Responsive — sidebar collapses to icon-only at 1024px. Dashboard cards wrap and stack on smaller screens.
