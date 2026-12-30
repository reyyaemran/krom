# Krom plan

**Decided 30 December 2026:** native iPhone app in SwiftUI. Android comes later as its own Kotlin app. This replaces the earlier Expo idea.

**Public until phase 4.** The repository is public while phases 1 to 3 use sample data, so cloud Mac builds are free. Make it private before any sign in, database or real company data goes in. If GitHub blocks builds, use Codemagic and make it private again.

## Phases

1. **Foundation.** Theme, fonts, icons, shared parts, Welcome, Today, profile drawer, pay rules, builds on a cloud Mac.
2. **Staff flow.** Join, check in and out with location, hours, leave, shifts, pay. Sample data.
3. **Owner flow.** Set up, team, requests, shifts, rules, month, pay day. Sample data.
4. **Supabase.** Phone sign in, database, check in without internet.
5. **Notifications, English and Khmer, accessibility.**
6. **Subscriptions** with Apple In-App Purchase.
7. **TestFlight, then the App Store.**
8. **Android** in Kotlin, from the same design files.

To use Krom on a real iPhone before phase 7, only the signing part of phase 7 has to move forward. It needs the Apple Developer membership.

## Where phase 1 stands

- The code is written. It has **not been compiled**, because there is no Mac and no Swift compiler where it was written.
- The expected numbers in the pay tests were checked against `krom.py`. The Swift tests themselves run for the first time on GitHub.
- The first cloud Mac build may show small errors to fix. Phase 1 is done when it builds and the comparison is close.

## Screens: 54

**Start**

| Screen | File | Status |
|---|---|---|
| Welcome | Welcome | Written, not built yet |
| Your phone number | Phone | Phase 4 |
| Enter the code | Code | Phase 4 |
| What do you do? | Role | Phase 2 |

**Staff joins**

| Screen | File | Status |
|---|---|---|
| Join your team | Join | Phase 2 |
| Your place and reminders | Allow | Phase 2 |

**Check in and out**

| Screen | File | Status |
|---|---|---|
| Today | Main | Written, not built yet |
| On shift | Working | Written, not built yet |
| Too far to check in | Far | Phase 2 |
| Asked to check in | FarSent | Phase 2 |
| Checked in with no internet | Offline | Phase 2 |
| Check in is paused | Paused | Phase 2 |
| Profile drawer | Profile | Written, not built yet |
| Notices | Notices | Phase 2 |

**Hours and shifts**

| Screen | File | Status |
|---|---|---|
| Your hours | Hours | Phase 2 |
| Fix a time | FixTime | Phase 2 |
| Time sent | FixSent | Phase 2 |
| Your shifts | MyShifts | Phase 2 |
| Swap a shift | Swap | Phase 2 |
| Swap asked | SwapSent | Phase 2 |
| A swap for you | SwapAsk | Phase 2 |

**Leave and pay**

| Screen | File | Status |
|---|---|---|
| Leave | Leave | Phase 2 |
| Ask for leave | Request | Phase 2 |
| Leave asked | Sent | Phase 2 |
| One leave request | LeaveDetail | Phase 2 |
| Pay | Pay | Phase 2 |
| Payslip | Payslip | Phase 2 |

**Owner sets up**

| Screen | File | Status |
|---|---|---|
| Your company | Company | Phase 3 |
| Check in place | Place | Phase 3 |
| Working hours | Times | Phase 3 |
| Team, first day | Empty | Phase 3 |
| Add your first staff | InviteFree | Phase 3 |

**Owner every day**

| Screen | File | Status |
|---|---|---|
| Team today | Team | Phase 3 |
| Owner drawer | Owner | Phase 3 |
| Requests | Requests | Phase 3 |
| Shifts | Shifts | Phase 3 |

**People and rules**

| Screen | File | Status |
|---|---|---|
| Add staff | Invite | Phase 3 |
| Dara Kim | Person | Phase 3 |
| Edit Dara | EditPerson | Phase 3 |
| Remove Dara | Remove | Phase 3 |
| Company rules | Rules | Phase 3 |

**Month and pay day**

| Screen | File | Status |
|---|---|---|
| This month | Month | Phase 3 |
| December pay | PayRun | Phase 3 |
| December is paid | PayDone | Phase 3 |

**Subscription**

| Screen | File | Status |
|---|---|---|
| Team, free plan is full | TeamFree | Phase 6 |
| Free plan is full | Limit | Phase 6 |
| Pick a plan | Plan | Phase 6 |
| You are on Pro 20 | PlanDone | Phase 6 |
| Your plan | Billing | Phase 6 |
| Change plan | Change | Phase 6 |
| Pro 20 is full | Limit20 | Phase 6 |
| Go back to free | Downgrade | Phase 6 |
| Pro 20 ends on 14 January | FreeDone | Phase 6 |
| Payment did not work | CardFailed | Phase 6 |

## Data model for phase 4

Every table has row level security. Staff read only their own rows. An owner reads and changes only their own company.

| Table | Main fields | Staff can | Owner can |
|---|---|---|---|
| `profiles` | user, name, phone, language | read and edit own | read their staff |
| `companies` | owner, name, time zone, place, distance allowed | read name and place | all |
| `company_rules` | company, grace minutes, overtime percent, meals, standard hours | read | all |
| `members` | company, user, role, job, monthly pay in cents, leave days, status | read own | all |
| `invites` | company, code, job, expires | use one code | all |
| `shifts` | member, date, start, end, lunch | read own | all |
| `attendance` | member, date, check in, check out, distance, source | add own through a function | read, fix |
| `time_fixes` | attendance, new times, reason, status | ask, read own | answer |
| `leave_requests` | member, kind, dates, status | ask, read own | answer |
| `shift_swaps` | from, to, shifts, status | ask, answer own | answer |
| `overtime_approvals` | attendance, minutes, status | read own | answer |
| `pay_runs` and `payslips` | company, month, amounts in cents, locked | read own payslip | all |
| `subscriptions` | company, plan, ends, state | no access | read. Only the server writes |

The server sets the check in time and checks the distance, so nobody can change the phone clock to look on time.

## Pay rules: check before real use

These come from the design, not from a lawyer. Ask a Cambodian accountant or labour lawyer about each one before anyone is paid with Krom.

- 208 hours in a month, and 150% for overtime.
- The rate for Sundays and public holidays. The Company rules screen shows 200%.
- Night work.
- Taking late time off pay, and taking all of it after 10 minutes.
- Unused leave paid out when someone goes.
- Tax and NSSF. Krom shows pay before both.

## Open questions

1. **Lunch.** Today one hour always comes off, even if someone takes 30 minutes or taps "Take a break" at another time. Is that right? This changes hours and pay, so it comes first.
2. Can staff check out from far away, or only from the shop?
3. Phone sign in sends an SMS for each code, and that costs money. SMS, or another way to sign in?
4. The app id is `dev.reyy.krom`. It can change until the first TestFlight upload.
5. The app icon is the Krom mark on grey, made as a stand in. Do you want a designed one?

## Small differences from the design

- The bottom bar and top buttons use Apple's Liquid Glass on iOS 26 and later, so they will not match the picture pixel for pixel. Older iPhones get the design's own glass.
- The three Khmer font files had the same internal name, and an iPhone would have loaded only one weight. The names are fixed in this copy. The letters are unchanged.
- Where a pay amount lands exactly on half a cent, this app rounds up. `krom.py` is sometimes one cent lower there.
