# 🔧 Toolroom Item Issue & Return
### SAP ABAP Cloud — RAP Unmanaged Application

![SAP](https://img.shields.io/badge/SAP-0FAAFF?style=for-the-badge&logo=sap&logoColor=white)
![ABAP](https://img.shields.io/badge/ABAP-Cloud-blue?style=for-the-badge)
![RAP](https://img.shields.io/badge/RAP-Unmanaged-orange?style=for-the-badge)
![OData](https://img.shields.io/badge/OData-V4-green?style=for-the-badge)

> A fully functional SAP Fiori Elements application built using the **ABAP RESTful Application Programming Model (RAP) — Unmanaged** approach. This project manages the lifecycle of toolroom items: issuing tools to employees and recording their return.

---

## 📌 Project Info

| Field | Value |
|-------|-------|
| **Project Title** | Toolroom Item Issue & Return |
| **Model Type** | RAP Unmanaged |
| **Binding Type** | OData V4 – UI (with Draft) |
| **Package** | `ZCIT_TOOLROOM_PKG` |
| **Naming Prefix** | `ZCIT_` … `_18` |
| **Developer** | 22IT018 |
| **Mentor** | — |

---

## 🎯 Objective

In the **Unmanaged** RAP model, all data persistence logic (INSERT / UPDATE / DELETE) is written manually inside ABAP classes. Think of it like driving a **manual-transmission car** — you have full control over when to shift gears (commit data) instead of letting the framework do it automatically.

This application tracks:
- 📤 **Issue** — recording which tools are handed out to which employees
- 📥 **Return** — updating quantity returned and tool condition
- 📋 **Status tracking** — OPEN / PARTIAL / CLOSED per issue document

---

## 🗂️ File Structure & Architecture

```
ZCIT_TOOLROOM_PKG/
│
├── Database Tables
│   ├── ZCIT_TOOL_T_18        ← Issue Header table
│   └── ZCIT_TITEM_T_18       ← Issue Item lines table
│
├── Draft Tables (auto-created via Quick Fix)
│   ├── ZCIT_TOOL_D_18        ← Draft buffer for Header
│   └── ZCIT_TITM_D_18        ← Draft buffer for Items
│
├── CDS Interface Views
│   ├── ZCIT_TOOL_I_18        ← Root Interface View (Header)
│   └── ZCIT_TITM_I_18        ← Child Interface View (Items)
│
├── CDS Consumption Views
│   ├── ZCIT_TOOL_C_18        ← Header Consumption View
│   └── ZCIT_TITM_C_18        ← Item Consumption View
│
├── Metadata Extensions
│   ├── ZCIT_TOOL_C_18        ← UI labels & layout for Header
│   └── ZCIT_TITM_C_18        ← UI labels & layout for Items
│
├── Behavior Definitions
│   ├── ZCIT_TOOL_I_18        ← Root BDef (Unmanaged)
│   └── ZCIT_TOOL_C_18        ← Projection BDef
│
├── ABAP Classes
│   ├── ZCIT_TOOL_UTL_18      ← Singleton buffer utility
│   ├── ZCIT_TOOL_HDR_18      ← Header behavior handler
│   ├── ZCIT_TOOL_ITM_18      ← Item behavior handler
│   └── ZCIT_TOOL_SAV_18      ← Saver class (DB persistence)
│
└── Service Layer
    ├── ZCIT_TOOL_SD_18       ← Service Definition
    └── ZCIT_TOOL_SB_18       ← Service Binding (OData V4 UI)
```

---

## 🏗️ Architecture Overview

```
┌─────────────────────────────────────────────────┐
│                   FIORI UI                       │
│           (Fiori Elements Preview)               │
└──────────────────────┬──────────────────────────┘
                       │ OData V4
┌──────────────────────▼──────────────────────────┐
│              SERVICE BINDING                     │
│              ZCIT_TOOL_SB_18                     │
└──────────────────────┬──────────────────────────┘
                       │
┌──────────────────────▼──────────────────────────┐
│            SERVICE DEFINITION                    │
│              ZCIT_TOOL_SD_18                     │
└──────────────────────┬──────────────────────────┘
                       │
┌──────────────────────▼──────────────────────────┐
│          CONSUMPTION VIEWS (Projection)          │
│   ZCIT_TOOL_C_18  ──────  ZCIT_TITM_C_18        │
│   + Metadata Extensions for UI layout            │
└──────────────────────┬──────────────────────────┘
                       │
┌──────────────────────▼──────────────────────────┐
│           INTERFACE VIEWS (CDS)                  │
│   ZCIT_TOOL_I_18  ──────  ZCIT_TITM_I_18        │
│   (Root)              Composition (Child)        │
└──────────────────────┬──────────────────────────┘
                       │
┌──────────────────────▼──────────────────────────┐
│         BEHAVIOR LAYER (Unmanaged)               │
│  ┌─────────────────────────────────────────┐    │
│  │  ZCIT_TOOL_HDR_18  (Header Handler)     │    │
│  │  → create / update / delete / read      │    │
│  │  → cba_ToolItem (create child items)    │    │
│  ├─────────────────────────────────────────┤    │
│  │  ZCIT_TOOL_ITM_18  (Item Handler)       │    │
│  │  → update / delete / read               │    │
│  ├─────────────────────────────────────────┤    │
│  │  ZCIT_TOOL_SAV_18  (Saver)              │    │
│  │  → save() : MODIFY / DELETE to DB       │    │
│  │  → cleanup() : clear buffer             │    │
│  ├─────────────────────────────────────────┤    │
│  │  ZCIT_TOOL_UTL_18  (Buffer Utility)     │    │
│  │  → Singleton holding transact. state    │    │
│  └─────────────────────────────────────────┘    │
└──────────────────────┬──────────────────────────┘
                       │
┌──────────────────────▼──────────────────────────┐
│              DATABASE TABLES                     │
│   ZCIT_TOOL_T_18        ZCIT_TITEM_T_18          │
│   (Issue Header)        (Issue Items)            │
└─────────────────────────────────────────────────┘
```

---

## 📋 Object Naming Convention

All objects follow the pattern: `ZCIT_<short>_18` — maximum **16 characters**.

| Object | Name | Purpose |
|--------|------|---------|
| DB Table | `ZCIT_TOOL_T_18` | Issue header records |
| DB Table | `ZCIT_TITEM_T_18` | Issued item lines |
| Draft Table | `ZCIT_TOOL_D_18` | Header draft buffer |
| Draft Table | `ZCIT_TITM_D_18` | Item draft buffer |
| CDS Root Interface | `ZCIT_TOOL_I_18` | Root interface view |
| CDS Child Interface | `ZCIT_TITM_I_18` | Child interface view |
| CDS Root Consumption | `ZCIT_TOOL_C_18` | Header consumption view |
| CDS Child Consumption | `ZCIT_TITM_C_18` | Item consumption view |
| Metadata Ext. | `ZCIT_TOOL_C_18` | Header UI layout |
| Metadata Ext. | `ZCIT_TITM_C_18` | Item UI layout |
| Behavior Def. | `ZCIT_TOOL_I_18` | Root BDef (Unmanaged) |
| Behavior Def. | `ZCIT_TOOL_C_18` | Projection BDef |
| ABAP Class | `ZCIT_TOOL_UTL_18` | Transactional buffer |
| ABAP Class | `ZCIT_TOOL_HDR_18` | Header handler |
| ABAP Class | `ZCIT_TOOL_ITM_18` | Item handler |
| ABAP Class | `ZCIT_TOOL_SAV_18` | Database saver |
| Service Definition | `ZCIT_TOOL_SD_18` | Service definition |
| Service Binding | `ZCIT_TOOL_SB_18` | OData V4 UI binding |

---

## 🚀 Setup & Deployment

### Prerequisites
- Eclipse ADT connected to an SAP BTP ABAP Environment or S/4HANA Cloud tenant
- Package `ZCIT_TOOLROOM_PKG` created in your system

### Build Order

Follow this exact sequence to avoid activation errors:

```
1.  ZCIT_TOOL_T_18      ← DB Table (Header)
2.  ZCIT_TITEM_T_18     ← DB Table (Items)
3.  ZCIT_TOOL_I_18  ┐   ← Interface Views
4.  ZCIT_TITM_I_18  ┘     (activate TOGETHER with Ctrl+Shift+F3)
5.  ZCIT_TOOL_C_18  ┐   ← Consumption Views
6.  ZCIT_TITM_C_18  ┘     (activate TOGETHER)
7.  ZCIT_TOOL_C_18      ← Metadata Extension (Header)
8.  ZCIT_TITM_C_18      ← Metadata Extension (Items)
9.  ZCIT_TOOL_I_18      ← Behavior Definition (creates draft tables via Quick Fix)
10. ZCIT_TOOL_D_18      ← Draft Table (Header) — via Quick Fix
11. ZCIT_TITM_D_18      ← Draft Table (Items)  — via Quick Fix
12. ZCIT_TOOL_UTL_18    ← Utility Class
13. ZCIT_TOOL_HDR_18    ← Header Handler Class (via Quick Fix on BDef)
14. ZCIT_TOOL_ITM_18    ← Item Handler Class   (via Quick Fix on BDef)
15. ZCIT_TOOL_SAV_18    ← Saver Class          (via Quick Fix on BDef)
16. ZCIT_TOOL_C_18      ← Projection Behavior Definition
17. ZCIT_TOOL_SD_18     ← Service Definition
18. ZCIT_TOOL_SB_18     ← Service Binding → Publish
```

> ⚠️ **Key tip:** Always activate Interface Views and Consumption Views **in pairs** (Ctrl+Shift+F3) to resolve circular composition references.

---

## 🧠 How the Unmanaged Model Works

```
User clicks SAVE in Fiori UI
        │
        ▼
RAP Framework calls MODIFY phase
  → lhc_ToolIssueHdr->create()   writes data to BUFFER (not DB)
  → lhc_ToolIssueHdr->update()   writes data to BUFFER
  → lhc_ToolIssueHdr->delete()   marks deletion in BUFFER
        │
        ▼
RAP Framework calls SAVE phase
  → lsc_zcit_tool_i_18->save()   reads BUFFER, runs MODIFY/DELETE on DB
        │
        ▼
RAP Framework calls CLEANUP phase
  → lsc_zcit_tool_i_18->cleanup()  clears the buffer (ZCIT_TOOL_UTL_18)
```

The `ZCIT_TOOL_UTL_18` utility class acts as a **Singleton transactional buffer** — a temporary in-memory store between the MODIFY and SAVE phases.

---

## 📱 Application Screens

| Screen | Description |
|--------|-------------|
| **List Page** | Shows all Tool Issue records with filters on Issue ID, Type, Employee, Status |
| **Object Page – Header** | Issue details: Employee, Department, Dates, Status, Remarks |
| **Object Page – Items** | Tool lines: Tool ID, Description, Category, Issued Qty, Returned Qty, Condition |

---

## 🔑 Key Fields

**Issue Header (`ZCIT_TOOL_T_18`)**
- `ISSUEID` — Unique issue document number (key)
- `ISSUETYPE` — `ISS` (Issue) or `RET` (Return)
- `EMPLOYEEID` / `EMPLOYEENAME` / `DEPARTMENT`
- `ISSUEDATE` / `EXPECTEDRETURNDATE`
- `STATUS` — `OPEN` / `PARTIAL` / `CLOSED`

**Issue Items (`ZCIT_TITEM_T_18`)**
- `ISSUEID` + `ITEMNO` — Composite key
- `TOOLID` / `TOOLDESCRIPTION` / `TOOLCATEGORY`
- `ISSUEDQTY` / `RETURNEDQTY` / `UOM`
- `CONDITION` — `GOOD` / `DAMAGED` / `LOST`

---

## 🐛 Troubleshooting

| Problem | Fix |
|---------|-----|
| Circular reference error on Interface Views | Activate both `ZCIT_TOOL_I_18` + `ZCIT_TITM_I_18` together via Ctrl+Shift+F3 |
| Draft table not found | Double-click draft table name in BDef → Quick Fix → Create database table |
| Saver class `unique` error | First line of BDef must be `unmanaged implementation in class zcit_tool_sav_18 unique;` |
| Data not saved to DB | Verify the `save` METHOD in Local Types of `ZCIT_TOOL_SAV_18` contains `MODIFY` statements |
| Service not visible after Publish | Unpublish → re-activate (Ctrl+F3) → Publish again |
| Items not showing under header | Check `redirected to composition child ZCIT_TITM_C_18` in the consumption view |

---

## 📄 Documentation

The full step-by-step user manual (Word document) with all ABAP code is available in this repository:  
📎 `RAP_Toolroom_Manual_22IT018.docx`

---

## 📜 License

This project is submitted as part of academic coursework. For educational use only.

---

<p align="center">Built with ❤️ using SAP ABAP Cloud · RAP Unmanaged · Fiori Elements</p>
