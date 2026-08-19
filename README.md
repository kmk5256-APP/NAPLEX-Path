# NAPLEX Path

**A beautiful, native iOS study companion for the North American Pharmacist Licensure Examination (NAPLEX).**

Built with SwiftUI + SwiftData. Clean clinical aesthetic, domain-weighted practice, readiness scoring, streaks, missed-question review, and detailed progress analytics.

---

## Features

- **Readiness Score** – Weighted composite of domain accuracy, volume, and consistency
- **Domain-aligned practice** matching the post-2025 NAPLEX Content Outline:
  - Foundational Knowledge for Pharmacy Practice (~25%)
  - Medication Use Process (~25%)
  - Person-Centered Assessment & Treatment Planning (~40%)
  - Professional Practice (~5%)
  - Pharmacy Management & Leadership (~5%)
- Quick Quiz / Timed Block / Domain Focus / Missed Review modes
- Detailed explanations after every question
- Progress dashboard with accuracy by domain, streaks, study time
- Spaced feel via missed-question queue
- Fully offline, private by design (all data stays on device)

## Question Bank

Includes 40+ original, high-quality practice questions covering:

- Pharmacokinetics & calculations
- Major therapeutic areas (HTN, diabetes, HF, ID, anticoagulation, asthma/COPD, etc.)
- Compounding & sterile prep (USP concepts)
- Medication safety, high-alert drugs, LASA
- Biostats, counseling, law/ethics, Beers criteria, vaccines, and more

All questions are original and written for educational practice. They are **not** real NABP items.

## Requirements

- Xcode 16+ (or latest)
- iOS 17.0+ deployment target
- Swift 5.10+

## How to Open & Run

1. Clone this repository
2. Open Xcode → **File → New → Project → iOS → App**
3. Product Name: `NAPLEXPath`
4. Interface: **SwiftUI**
5. Storage: **SwiftData** (or None – the code already sets up the container)
6. Delete the default `ContentView.swift` and `NAPLEXPathApp.swift` that Xcode creates
7. Drag the entire `NAPLEXPath` folder (all source files) into your project, checking “Copy items if needed”
8. Make sure the target membership is set for all files
9. Build & run on simulator or device

Alternatively, if you prefer a single-target setup, create the project then replace the source files with the ones in this repo.

## Project Structure

```
NAPLEXPath/
├── NAPLEXPathApp.swift          # App entry + SwiftData container
├── ContentView.swift            # Tab root + onboarding gate
├── Models/
│   ├── Domain.swift
│   ├── Question.swift
│   └── UserProgress.swift
├── Data/
│   └── QuestionBank.swift       # All practice questions
├── ViewModels/
│   └── ProgressManager.swift
├── Views/
│   ├── Home/
│   ├── Practice/
│   ├── Progress/
│   ├── Topics/
│   ├── Onboarding/
│   └── Components/ (inline)
└── Utilities/
    └── ColorTheme.swift
```

## Customization Ideas

- Add more questions to `QuestionBank.swift`
- Expand to include MPJE state law packs
- Add widgets for readiness score
- CloudKit sync for multi-device (optional)
- Export study reports as PDF

## License

MIT – free to use, modify, and build upon for personal or commercial projects.  
NAPLEX® is a registered trademark of the National Association of Boards of Pharmacy. This project is not affiliated with or endorsed by NABP.

---

Made for pharmacy students and graduates who want a clean, focused, native study tool.
