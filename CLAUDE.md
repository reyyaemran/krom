# Rules for working on Krom

- Native SwiftUI. Android is a separate Kotlin app, later. There is no Mac: builds run in the cloud and the work is reviewed on a phone.
- The design is the "Krom" folder in the owner's Google Drive. Match it. The screen files win over the DNA document on sizes.
- Every colour comes from `KromTheme`. No colour is typed into a screen. `scripts/check_project.py` checks this.
- Cards are never glass. Glass is only for the bottom bar, round top buttons and sheets.
- Money is whole cents. Pay, plan and shift rules live in `Packages/KromRules` and every change needs a test.
- Read the location only at the moment of check in or check out. Never in the background.
- Staff never see plans or prices.
- Database changes are SQL files for the owner to run. Every table has row level security.
- Never ask for a key or password in chat, and never commit one.
- **This repository is public during phases 1 to 3.** Only made-up people and amounts. No keys, no real staff, customer or company data, no Supabase details. It goes private before phase 4.
- Batch changes before adding the `build-ios` label. Mac runs are free while public, and limited once private.
