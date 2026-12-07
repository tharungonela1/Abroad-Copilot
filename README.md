# AbroadCopilot 🎓✈️

**An AI-native iOS companion streamlining university discovery, study planning, document management, and visa/loan tracking for international students.**

---

## 💡 The Problem
Applying to universities abroad and relocating internationally involves juggling high-stakes deadlines across disconnected tools—course portals, visa guidance pages, financial spreadsheets, and local folders. Missed steps lead to costly delays.

## 🚀 The Solution
**AbroadCopilot** consolidates the end-to-end international student workflow into a unified, native iOS experience:
- **Home Dashboard:** Personalized study plan generation and recommended university shortlists.
- **University Explorer:** Streamlined discovery and filtering by country, discipline, and program fit.
- **AI Copilot:** Conversational assistant tailored to admissions queries and study roadmaps.
- **Document Vault:** Centralized repository for academic transcripts, SOPs, and application files.
- **Relocation & Finance Suite:** Integrated **Visa Checklist** and **Education Loan Tracker** built into the user profile.

---

## 🛠 Architecture & Technical Highlights
Built natively in **Swift** and **SwiftUI** with clean separation of concerns so new AI endpoints and data sources can be plugged in without refactoring UI layers:

- **Dependency Injection (`DependencyContainer`):** Centralizes service and ViewModel instantiation (`HomeViewModel`, `UniversityExplorerViewModel`, `DocumentVaultViewModel`, `AICopilotViewModel`, `ProfileViewModel`, `VisaChecklistViewModel`, `LoanTrackerViewModel`) for testability and modularity.
- **Deep Linking (`onOpenURL`):** Supports direct URI routing to core app tabs (`home`, `explore`, `docs`, `ai`, `profile`) for push notifications and external web handoffs.
- **Design System (`DesignSystemGallery` & `AppColors`):** Custom component tokens supporting both Light and Dark appearances out of the box.

---

## 📸 MVP Preview
*(Upload your 4 simulator screenshots into an `assets/` folder in your repo and link them here)*

| Home & Study Plan | AI Copilot | Profile & Trackers |
| :---: | :---: | :---: |
| ![Home](assets/home.png) | ![AI Copilot](assets/ai.png) | ![Profile](assets/profile.png) |

---

## 🗺 Roadmap
- [x] Core SwiftUI 5-tab navigation & modular ViewModel architecture
- [x] Custom Design System & Light/Dark mode previews
- [x] URI Deep-linking support
- [ ] Live LLM backend integration for dynamic university & visa Q&A
- [ ] Cloud sync & encrypted PDF parsing for the Document Vault
- [ ] TestFlight beta with international students in London

---

## 🤝 Connect
Built by **Tharun Gonela** (MSc Data Science, London).  
Interested in collaborating, testing the beta, or discussing early-stage EdTech ventures? Connect on [LinkedIn](YOUR_LINKEDIN_URL).
