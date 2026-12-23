# QuickBite – Smart Canteen Pre-Ordering System (100% Pure Vegetarian)

A complete, modern, responsive, frontend-only pre-ordering web application built with **HTML5, CSS3, Bootstrap 5.3.3, and vanilla JavaScript**.

---

## 🥗 Highlights & Core Philosophy

- **100% Pure Vegetarian Guarantee:** Every single dish is strictly vegetarian (Burgers, Dosas, Thalis, Sandwiches, Chaat, Biryani, Shakes, Pizzas, Desserts) featuring iconic green vegetarian badge indicators.
- **Three Independent Panels:**
  1. **User / Student Panel:** Menu browsing, advanced filters, interactive cart, pickup slot scheduling, live order status tracker, profile management.
  2. **Admin Panel:** Management dashboard, Chart.js analytics, food catalog CRUD, categories manager, live orders console, user directory, CSV export & print reports.
  3. **Canteen Staff Panel:** High-contrast kitchen display, step-by-step preparation queue, pickup token verification desk, and instant portion & availability toggles.
- **Pure Frontend Architecture:** Runs directly in any web browser without any server, database, or backend installation.
- **Reactive LocalStorage Engine:** Fully persistent demo data for food items, categories, cart, orders workflow, and user sessions.

---

## 📁 Project Folder Structure

```text
QuickBite/
├── index.html                   # Public Homepage & Showcase
├── login.html                   # Shared Login with 1-click Demo Roles
├── register.html                # Registration with validation & strength meter
│
├── user/                        # USER / STUDENT PANEL
│   ├── dashboard.html           # Welcome hero, categories, quick links & active orders
│   ├── menu.html                # Full menu with search, category & price range filters
│   ├── food-details.html        # Detailed recipe specs, ingredients & quantity selector
│   ├── cart.html                # Cart management, qty adjustments, tax & subtotal
│   ├── checkout.html            # 15-minute pickup slot selector & diner info
│   ├── order-confirmation.html  # Order token display & receipt view
│   ├── my-orders.html           # Order history, live status stepper & reorder
│   └── profile.html             # Diner details, credentials & preferences
│
├── admin/                       # CANTEEN ADMIN PANEL
│   ├── dashboard.html           # Executive analytics & Chart.js visualizations
│   ├── manage-food.html         # Add, edit, delete dishes & toggle availability
│   ├── manage-categories.html   # Category CRUD & dish count counters
│   ├── manage-orders.html       # Order status overrides & detail viewer
│   ├── manage-users.html        # Student/diner directory & active status toggle
│   └── sales-reports.html       # Revenue analytics, Chart.js trends & CSV export
│
├── staff/                       # CANTEEN KITCHEN STAFF PANEL
│   ├── dashboard.html           # Kitchen summary, live clock & active tickets
│   ├── preparation-queue.html   # One-click cooking progression (Accept -> Cook -> Ready)
│   ├── ready-for-pickup.html    # Student token verification desk & collection handover
│   └── stock-availability.html  # Portions stepper & instant Sold Out toggles
│
├── assets/
│   ├── css/
│   │   └── style.css            # Custom CSS & design system
│   └── js/
│       └── script.js            # Core JS engine, LocalStorage & helpers
│
└── README.md                    # Project documentation & instructions
```

---

## 🚀 How to Run the Website

No `node_modules`, npm, Python, or backend server installation is required.

### Method 1: Direct File Opening
1. Open the project folder (`d:\CanteenPre-Oreder`).
2. Double-click `index.html` to open it directly in Google Chrome, Microsoft Edge, Mozilla Firefox, or Safari.

### Method 2: Local HTTP Server (Optional)
If you prefer a local server (e.g. VS Code Live Server or Python):
```bash
# Python 3
python -m http.server 5500

# Node.js npx
npx serve .
```
Navigate to `http://localhost:5500`.

---

## 🔑 Demo Access & Role Switching

Every page includes an interactive **Top Demo Bar** allowing 1-click transitions between panels:

| Role | Demo Email | Default Password | Panel Entrypoint |
| :--- | :--- | :--- | :--- |
| **Student / Diner** | `rahul.sharma@college.edu` | `demo123` | [`user/dashboard.html`](file:///d:/CanteenPre-Oreder/user/dashboard.html) |
| **Canteen Admin** | `admin.canteen@quickbite.com` | `admin123` | [`admin/dashboard.html`](file:///d:/CanteenPre-Oreder/admin/dashboard.html) |
| **Kitchen Staff** | `kitchen.lead@quickbite.com` | `staff123` | [`staff/dashboard.html`](file:///d:/CanteenPre-Oreder/staff/dashboard.html) |

---

## 🎨 Design System & Color Palette

- **Primary Warm Orange:** `#FF6600` (hover: `#E55B00`) – Appetizing, high-energy dining tone.
- **Pure Vegetarian Green:** `#16A34A` (bg: `#DCFCE7`) – Standard green dot symbol on every dish.
- **Warm Cream / Ivory:** `#FFFDF9` / `#FFF8F0` – Warm café aesthetics.
- **Dark Slate Sidebar:** `#111827` / `#0F172A` – High contrast for administrative and kitchen displays.
- **Typography:** `Plus Jakarta Sans` with clean weight hierarchy.

---

## ⚡ Functional Demonstration Highlights

1. **End-to-End Order Lifecycle:**
   - **User:** Adds items to cart $\rightarrow$ proceeds to checkout $\rightarrow$ selects 12:45 PM pickup slot $\rightarrow$ places order $\rightarrow$ receives token `TK-15`.
   - **Staff:** Sees ticket appear in `staff/preparation-queue.html` $\rightarrow$ clicks **Accept Order** $\rightarrow$ clicks **Start Preparing** $\rightarrow$ clicks **Mark as Ready**.
   - **Counter Desk:** Staff inputs token `TK-15` in `staff/ready-for-pickup.html` $\rightarrow$ verifies diner $\rightarrow$ clicks **Handover & Mark Collected**.
   - **Admin:** Order status automatically syncs in `admin/manage-orders.html` and is reflected in `admin/sales-reports.html`.
2. **Menu Management:**
   - Add new dishes, edit pricing, or toggle Sold Out in `admin/manage-food.html`.
   - Any dish marked Sold Out immediately displays an overlay and disables the "Add to Cart" button in the User Panel.
3. **Data Export & Reports:**
   - Export sales to CSV format directly from the browser in `admin/sales-reports.html`.
   - Optimized print CSS styles for invoices and kitchen preparation slips.
4. **Data Reset:**
   - A convenient "Reset Demo Data" button in the footer resets all localStorage entries back to initial seeded values.

---

*QuickBite – 100% Pure Vegetarian Smart Canteen Pre-Ordering System.*
