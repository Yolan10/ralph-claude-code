# Ralph Loops — FLIGHTS PHASE
## Route: HKG → DPS → HKT → CNX → HKG
## Dates: 09.03.2026 – 26.03.2026 | Generated: 03.03.2026 | URGENCY: HIGH (6 days to departure)

---

## Context & Budget Baseline

| Leg | Route | Depart | Cheapest | Target Budget | Best Carrier |
|-----|-------|--------|----------|---------------|--------------|
| 1 | HKG → DPS | 09.03 | $109 | $109–150 | HK Airlines (HX) or Vietjet (VJ) |
| 2 | DPS → HKT | 13–14.03 | $68 | $68–130 | Scoot (TR) via SIN |
| 3 | HKT → CNX | 18–19.03 | $38 | $38–55 | Thai Vietjet (VZ) direct |
| 4 | CNX → HKG | 25–26.03 | $84 | $84–130 | HK Express (UO) direct |
| | **TOTAL** | | **$299** | **$299–465** | |

**Hard budget ceiling:** $465 all-in (economy, carry-on only strategy preferred)
**Booking urgency tier:** LEG 1 (09.03) = CRITICAL; LEG 4 (25–26.03) = HIGH; LEGS 2–3 = MEDIUM

---

## LOOP 1 — Live Price Snapshot: All 4 Legs Simultaneously

**GOAL:** Get today's actual prices for all 4 legs before any booking decision. Prices from research file are estimates — confirm real-time fares right now. Identify if any leg has spiked beyond budget.

### Search Queries to Run (open all in parallel tabs)

**Tab 1 — Google Flights (Leg 1):**
```
URL: https://www.google.com/travel/flights
Search: HKG → DPS | Date: 09 Mar 2026 | 1 adult | Economy | One-way
Sort by: Price
```

**Tab 2 — Google Flights (Leg 2):**
```
URL: https://www.google.com/travel/flights
Search: DPS → HKT | Date: 13 Mar 2026 | 1 adult | Economy | One-way
Also check: 14 Mar 2026 (±1 day flexibility)
Sort by: Price
```

**Tab 3 — Google Flights (Leg 3):**
```
URL: https://www.google.com/travel/flights
Search: HKT → CNX | Date: 18 Mar 2026 | 1 adult | Economy | One-way
Also check: 19 Mar 2026
Sort by: Price
```

**Tab 4 — Google Flights (Leg 4):**
```
URL: https://www.google.com/travel/flights
Search: CNX → HKG | Date: 25 Mar 2026 | 1 adult | Economy | One-way
Also check: 26 Mar 2026
Sort by: Price
```

**Tab 5 — Skyscanner cross-check:**
```
URL: https://www.skyscanner.com
Run all 4 searches above. Skyscanner often shows LCCs Google misses.
Specifically check Leg 2 (DPS→HKT) — Scoot may not appear on Google.
```

### Actions to Take

1. Open all 5 tabs simultaneously.
2. For each leg, record: carrier name, price (USD), departure time, arrival time, stops, baggage inclusion.
3. Take a screenshot or copy prices into the output file below.
4. Flag any leg where cheapest option exceeds budget ceiling:
   - Leg 1 > $180 = ALERT
   - Leg 2 > $150 = ALERT
   - Leg 3 > $70 = ALERT
   - Leg 4 > $150 = ALERT

### Output File to Write

`/home/fortress/ralph/ralph-claude-code/staycation_26/data/flights_live_prices.md`

Structure:
```
## Live Price Snapshot — [DATE TIME]
### Leg 1 HKG→DPS 09.03
| Carrier | Price USD | Depart | Arrive | Stops | Bags |
...
### Leg 2 DPS→HKT 13.03 or 14.03
...
### Leg 3 HKT→CNX 18.03 or 19.03
...
### Leg 4 CNX→HKG 25.03 or 26.03
...
## TOTAL CHEAPEST COMBINATION: $XXX
## ALERT FLAGS: [none / list legs with price spikes]
```

### Decision Point

- If all legs within budget → proceed to Loop 2 (booking sequence)
- If Leg 1 > $200 → trigger Loop 1B (Leg 1 emergency alternatives)
- If any mid-trip leg > 2x expected → check date flexibility before booking Leg 1

---

## LOOP 1B — Emergency Alternatives (Triggered only if Leg 1 > $200 or any leg spiked)

**GOAL:** Find alternative routing or dates if primary options have spiked due to 6-day proximity.

### Search Queries

**For Leg 1 spike (HKG→DPS):**
```
Google Flights: HKG → DPS | Flexible dates: 08–10 Mar 2026 | Price calendar view
Vietjet direct: https://www.vietjetair.com → Book → HKG to SGN + SGN to DPS (split ticket)
AirAsia: https://www.airasia.com → HKG → KUL → DPS (check as separate bookings if needed)
Trip.com: https://www.trip.com → HKG to DPS → sort cheapest
```

**For Leg 4 spike (CNX→HKG):**
```
hkexpress.com: https://www.hkexpress.com → direct search CNX→HKG → check 24, 25, 26 Mar calendar
Google Flights: CNX → HKG | Date range: 24–26 Mar 2026 | Price calendar
Thai AirAsia direct: https://www.airasia.com → CNX → HKG
```

### Actions

1. Use Google Flights price calendar (grid view) to find cheapest ±2 days on spiked leg.
2. If Leg 1 spike: check if 08.03 departure is cheaper (saves 1 day, same Bali time).
3. If Leg 4 spike: check 24.03 (one day earlier) — HK Express flash sale probability higher on Mon/Tue.
4. Record best alternative in output file with delta vs. original plan.

### Output File to Write

Append to: `/home/fortress/ralph/ralph-claude-code/staycation_26/data/flights_live_prices.md`

Add section:
```
## EMERGENCY ALTERNATIVES (Loop 1B)
### Leg X — Alternative options
| Carrier | Date | Price | vs. Original | Notes |
...
## REVISED TOTAL IF ALTERNATIVES USED: $XXX
```

### Decision Point

- Select best date/route combination across all 4 legs.
- Lock in the exact flight options (carrier + flight number + date + time) before moving to Loop 2.
- Document chosen options explicitly — you will book these in Loop 3.

---

## LOOP 2 — Booking Sequence Strategy

**GOAL:** Determine the optimal ORDER in which to book the 4 legs. The sequence matters because: (a) Leg 1 is most time-sensitive (6 days out), (b) Leg 3 and Leg 4 have date dependencies on Legs 1 and 2 respectively, (c) some carriers have limited payment windows.

### Analysis to Perform (no new searches — use Loop 1 data)

Work through these questions using the live price data from Loop 1:

**Question 1: Which leg has highest volatility risk?**
- Leg 1 (09.03) — 6 days out, LCC seats selling fast → BOOK FIRST
- Leg 4 (25–26.03) — 3 weeks out, HK Express dominant, stable pricing → BOOK SECOND
- Leg 2 (13–14.03) — Scoot via SIN, moderate demand → BOOK THIRD
- Leg 3 (18–19.03) — Thai Vietjet, cheapest, domestic Thailand, low risk → BOOK LAST

**Question 2: Are any legs on the same carrier allowing bundle savings?**
- Check: if Leg 1 is HX (Hong Kong Airlines) and Leg 4 is also available on HX, compare bundle vs. separate.
- Check: if using AirAsia for Leg 1 (via KUL) and Leg 2 (via KUL), check AirAsia multi-city.
- Check: https://www.airasia.com → "Multi-city" tab → HKG→KUL→DPS then DPS→HKT (may consolidate baggage).

**Question 3: Date dependency chain**
```
Leg 1 departs 09.03 → arrives DPS 09.03 (same day, ~5-6h flight)
Leg 2 departs 13.03 or 14.03 → minimum 4 days in Bali after Leg 1 arrival ✓
Leg 3 departs 18.03 or 19.03 → minimum 4-5 days in Phuket after Leg 2 arrival
Leg 4 departs 25.03 or 26.03 → minimum 6-7 days in Chiang Mai after Leg 3 arrival
```
Confirm: each leg's chosen date leaves adequate time in destination (minimum 3 nights).

**Question 4: Payment window — any expiry risk?**
- LCC bookings (Vietjet, AirAsia, Scoot): typically 30-min payment window after seat hold.
- Full-service (Cathay Pacific, HK Airlines): may allow 24h hold.
- Implication: book each leg fully (payment complete) before moving to next — do not hold multiple simultaneously unless confident payment can complete within window.

### Actions to Take

1. Write out the final booking sequence with rationale.
2. Prepare all payment info (card, billing address) before starting booking sessions.
3. Note exact URLs for each carrier's booking page.
4. Set timer: allow 20 minutes per leg booking session.

### Output File to Write

`/home/fortress/ralph/ralph-claude-code/staycation_26/src/flights_booking_plan.md`

Structure:
```
## Flights Booking Plan — [DATE]
## Booking Sequence
### BOOK #1 — Leg 1: HKG → DPS (09.03)
- Carrier: [NAME]
- URL: [DIRECT BOOKING URL]
- Price confirmed: $XXX
- Flight number: [if known]
- Departure: [TIME]
- Arrival: [TIME]
- Stops: [none / via XXX]

### BOOK #2 — Leg 4: CNX → HKG (25 or 26.03)
...

### BOOK #3 — Leg 2: DPS → HKT (13 or 14.03)
...

### BOOK #4 — Leg 3: HKT → CNX (18 or 19.03)
...

## Bundle Check
- AirAsia multi-city check: [result]
- Same-carrier savings available: [yes/no, details]

## Payment Prep
- Card to use: [Visa/MC/Amex — note which carriers surcharge Amex]
- Billing address ready: [yes]
- Total expected outlay: $XXX
```

### Decision Point

- Confirm booking sequence (always: Leg 1 first, no exceptions given 6-day urgency).
- Confirm exact flights chosen for each leg.
- Confirm no date conflicts in the chain.
- Proceed to Loop 3 to execute the bookings.

---

## LOOP 3 — Baggage Strategy Decision

**GOAL:** Decide carry-on only vs. checked bag for each leg before booking, since baggage must be selected during booking. Wrong decision costs $30–80 per leg if changed post-booking on LCCs. This loop runs concurrently with booking sequence review (before executing any booking).

### Research to Run

**LCC baggage policies — open these pages:**

```
Vietjet Air baggage: https://www.vietjetair.com/Sites/Web/en-US/baggageInfo
HK Airlines baggage: https://www.hongkongairlines.com/en_HK/info/baggage
AirAsia baggage: https://www.airasia.com/aa/en/travel-info/baggage-allowance.page
Scoot baggage: https://www.flyscoot.com/en/plan-your-trip/baggage
Thai Vietjet baggage: https://www.thaivietjet.com/en/baggageinfo
HK Express baggage: https://www.hkexpress.com/en-hk/before-you-fly/baggage/
```

**Key questions to answer for each carrier:**

| Question | Why It Matters |
|----------|----------------|
| What is included carry-on allowance (kg + dimensions)? | LCCs vary: 7kg to 10kg |
| What is cost to add 20kg checked bag at booking vs. at airport? | Airport surcharge 2-3x booking price |
| Is cabin bag included in base fare or extra? | Vietjet/AirAsia sometimes charge for overhead bin |
| Is there a combo bag deal (cabin + checked) cheaper than separate? | Often yes — book together |

### Strategy Framework

Apply this decision logic for each leg:

```
IF trip is carry-on only across all 4 legs:
  → Select carry-on only for all legs (cheapest total)
  → Ensure carry-on fits ALL 4 carriers' dimensions (smallest common denominator)
  → Standard safe size: 56x36x23cm, max 10kg

IF checked bag needed (e.g., surfboard, large luggage):
  → Add checked bag ONLY to legs where needed
  → Compare: adding 20kg check-in bag at booking price per leg
  → Decision: add to Leg 1 (HKG→DPS longest leg, most likely to need it)
  → Consider: leaving checked bag at hotel storage in Bali/Phuket if only needed HKG→DPS return

IF baggage cost across all 4 legs exceeds $80:
  → Reconsider: ship bag via courier or pack lighter
```

### Carry-On Dimension Cross-Check

Record each carrier's carry-on limits:

| Carrier | Max Weight | Max Dimensions | Overhead Bin Included? |
|---------|------------|----------------|------------------------|
| HX / VJ / QZ (Leg 1) | ? | ? | ? |
| Scoot TR (Leg 2) | ? | ? | ? |
| Thai Vietjet VZ (Leg 3) | ? | ? | ? |
| HK Express UO (Leg 4) | ? | ? | ? |
| **Safe cross-carrier bag** | 7kg | 56x36x23cm | Check per carrier |

### Actions to Take

1. Check all 4 carrier baggage pages (5 minutes each, can scan quickly).
2. Fill in the carry-on dimension table.
3. Decide: carry-on only (preferred, cheapest) or which leg(s) need checked bag.
4. If carry-on only: note the tightest dimension restriction — pack to that.
5. If adding checked bag: calculate cost delta and add to total budget.

### Output File to Write

Append baggage section to: `/home/fortress/ralph/ralph-claude-code/staycation_26/src/flights_booking_plan.md`

```
## Baggage Strategy
### Decision: [CARRY-ON ONLY / CHECKED BAG ON LEG(S) X]
### Carry-on limits (smallest common denominator across all 4 carriers)
- Max weight: Xkg
- Max dimensions: XXxXXxXXcm
- Overhead bin included on all legs: [yes/no — details if no]

### Checked bag costs if needed
| Leg | Carrier | 20kg at booking | 20kg at airport | Decision |
...

### Total baggage added cost: $XX
### Revised total flights budget: $XXX
```

### Decision Point

- Finalize: carry-on only OR which specific legs get checked bag add-on.
- This decision must be made BEFORE opening any booking session (cannot efficiently change mid-booking).
- Carry-on only is default recommendation given 17-day trip across 4 cities — packing light is operationally correct.

---

## LOOP 4 — Execute Booking: Leg 1 (HKG → DPS, 09.03) — CRITICAL

**GOAL:** Complete the booking for Leg 1. This is the most urgent booking — 6 days to departure, seat inventory dropping.

### Pre-Booking Checklist (run before opening booking page)

- [ ] Passport details ready (name exactly as on passport, expiry date, nationality)
- [ ] Credit card ready (avoid Amex on LCCs — they often surcharge or reject)
- [ ] Email address ready for booking confirmation
- [ ] Baggage decision confirmed from Loop 3
- [ ] Exact flight chosen from Loop 1 (carrier, flight number, date, time)

### Booking Steps — Primary Option (HK Airlines HX or Vietjet VJ)

**If HK Airlines (HX) — Direct nonstop:**
```
1. Open: https://www.hongkongairlines.com
2. Select: One-way | HKG → DPS | 09 Mar 2026 | 1 adult | Economy
3. Select cheapest fare class — confirm baggage inclusion
4. Enter passenger details (name as on passport — NO TYPOS)
5. Select seat: choose middle/aisle economy (avoid paying for seat selection if $0 base)
6. Baggage: add per Loop 3 decision
7. Payment: Visa/Mastercard
8. Complete payment within 30-min window
9. Download/screenshot confirmation page IMMEDIATELY
10. Forward confirmation email to personal inbox
```

**If Vietjet (VJ) — via SGN or HAN:**
```
1. Open: https://www.vietjetair.com
2. Select: One-way | HKG → DPS | 09 Mar 2026 | 1 adult | Economy
3. Check connection time at SGN/HAN: must be ≥90 minutes (LCC standard)
4. Select SkyBoss or Eco fare — confirm what is included
5. Add baggage if needed (cheaper at booking than airport)
6. Enter passenger details exactly as passport
7. Payment: use card with no foreign transaction fee if possible
8. Complete payment — screenshot confirmation
```

**If AirAsia (QZ) via KUL:**
```
1. Open: https://www.airasia.com
2. Select: One-way | HKG → DPS | 09 Mar 2026
3. Note: this is a connecting flight — check minimum connection 90min at KUL
4. AirAsia books as single ticket — baggage transferred (confirm this)
5. Add AirAsia MOVE insurance if offered: skip (not needed for domestic connections)
6. Enter passenger details
7. Payment: no Amex, use Visa/MC
8. Screenshot confirmation
```

### Actions After Booking Complete

1. Save confirmation number and booking reference.
2. Check: does confirmation show correct passenger name, date, route, baggage?
3. Screenshot the full confirmation page.
4. Write booking details into output file.
5. Set reminder: check in online 24h before departure (09.03, check-in opens 08.03).

### Output File to Write

`/home/fortress/ralph/ralph-claude-code/staycation_26/data/flights_confirmed.md`

```
## Confirmed Flight Bookings
### LEG 1 — HKG → DPS | 09.03.2026 ✅ BOOKED
- Carrier: [NAME]
- Flight: [FLIGHT NUMBER]
- Depart: [TIME HKG]
- Arrive: [TIME DPS]
- Booking ref: [XXXXXXXX]
- Price paid: $XXX (incl. taxes)
- Baggage: [carry-on only / 20kg checked]
- Confirmation email: [sent to XXX@xxx.com]
- Check-in opens: 08.03.2026

### LEG 2 — PENDING
### LEG 3 — PENDING
### LEG 4 — PENDING
```

### Decision Point

- If booking completes: immediately proceed to Loop 5 (Leg 4 booking).
- If payment fails: retry with different card, or try alternate carrier (do not delay — re-check prices, re-book within 15 minutes).
- If sold out: go back to Loop 1B alternatives immediately.

---

## LOOP 5 — Execute Booking: Leg 4 (CNX → HKG, 25 or 26.03) — HIGH PRIORITY

**GOAL:** Book the return leg to Hong Kong. HK Express (UO) dominates this route with ~94% of bookings. Book directly on hkexpress.com for lowest price and best service.

### Booking Steps — Primary Option (HK Express UO)

```
1. Open: https://www.hkexpress.com
2. Select: One-way | CNX → HKG | 25 Mar 2026 | 1 adult | Economy
   (also check 26 Mar if 25 Mar is pricier — saves nothing being rigid on date)
3. Select cheapest fare bundle — "Basic" fare = carry-on only
4. Note: HK Express "Basic" includes 7kg cabin bag only — add 20kg checked if needed
5. Seat selection: skip free middle seats, or pay $5-10 for preferred aisle
6. Enter passenger details (passport exact spelling)
7. Payment: HK Express accepts Visa/MC/Alipay/WeChat Pay
8. Complete booking — download PDF receipt
9. Note: HK Express app allows easy mobile check-in (download app post-booking)
```

**Alternative: Thai AirAsia (FD) if HK Express sold out or > $150:**
```
1. Open: https://www.airasia.com
2. One-way | CNX → HKG | 25 Mar 2026
3. Thai AirAsia connects via BKK DMK — check connection time ≥90 min
4. Compare total price including baggage vs. HK Express
```

### Actions After Booking

1. Record confirmation number.
2. Download HK Express app — register account, load booking (mobile check-in).
3. Append to confirmed bookings file.
4. Set check-in reminder: 24h before departure (check-in opens 24.03.2026).

### Output to Update

Append Leg 4 confirmation to: `/home/fortress/ralph/ralph-claude-code/staycation_26/data/flights_confirmed.md`

### Decision Point

- If booked: proceed to Loop 6 (Leg 2 booking).
- If sold out on 25.03: book 26.03 — verify this still allows return to HKG by a workable time.
- Running total after Legs 1 + 4: should be $193–$280. If over $300 for just 2 legs, reassess budget.

---

## LOOP 6 — Execute Booking: Leg 2 (DPS → HKT, 13 or 14.03) — MEDIUM PRIORITY

**GOAL:** Book the Bali → Phuket leg. Scoot via Singapore is the cheapest option. Alternatively, Indonesia AirAsia direct if price difference is minimal.

### Booking Steps — Primary Option (Scoot TR via SIN)

```
1. Open: https://www.flyscoot.com
2. Select: One-way | DPS → HKT | 13 Mar 2026 | 1 adult
   (check 14 Mar too — Scoot schedules vary)
3. Note: this is a connecting flight via SIN (Singapore Changi)
4. Check connection time: Changi minimum 90 min for connecting flights (Scoot recommends ≥2h)
5. Scoot "FlyBag" bundle = cheapest with 15kg checked bag option
6. "FlyBagEat" = adds meal (skip if budget-focused)
7. Enter passenger details
8. Payment: Visa/MC accepted; no Amex
9. Confirm booking — note: Scoot is Qantas-era LCC, reliable connection at SIN
```

**Alternative: Indonesia AirAsia (QZ) direct nonstop DPS → HKT:**
```
1. Open: https://www.airasia.com
2. One-way | DPS → HKT | 13 Mar 2026
3. Direct flight (~3h35m) vs. Scoot via SIN (~6-8h with connection)
4. If AirAsia direct is within $30 of Scoot, choose AirAsia — faster, less risk
5. AirAsia X from Bali: check if it's AirAsia Indonesia (QZ) — shorter flight, domestic LCC
```

**Decision matrix: Scoot vs. AirAsia direct:**

| Factor | Scoot via SIN | AirAsia Direct |
|--------|---------------|----------------|
| Price | $68–104 | $104–208 |
| Travel time | 6–8h (with layover) | 3h35m |
| Connection risk | Moderate (SIN reliable) | None |
| Baggage transfer | Yes (single ticket) | Yes |
| Recommendation | If saving > $40 | If price gap < $40 |

### Output to Update

Append Leg 2 confirmation to: `/home/fortress/ralph/ralph-claude-code/staycation_26/data/flights_confirmed.md`

### Decision Point

- Book whichever option wins the Scoot vs. AirAsia matrix above.
- If chosen date 13.03 is expensive: try 14.03.
- Ensure arrival HKT on 13.03 or 14.03 allows at least 4 nights in Phuket before Leg 3 on 18.03.

---

## LOOP 7 — Execute Booking: Leg 3 (HKT → CNX, 18 or 19.03) — LOWER URGENCY

**GOAL:** Book the cheapest domestic Thailand leg. Thai Vietjet (VZ) is the clear price winner at $38–45. This leg has most flexibility and lowest booking risk.

### Booking Steps — Primary Option (Thai Vietjet VZ)

```
1. Open: https://www.thaivietjet.com
2. Select: One-way | HKT → CNX | 18 Mar 2026 | 1 adult | Economy
   (check 19 Mar too for cheaper options)
3. VZ Eco fare = base with 7kg cabin bag
4. VZ Deluxe = adds 20kg checked bag — only add if needed
5. Enter passenger details
6. Payment: Thai Vietjet accepts Visa/MC
7. NOTE: Thai Vietjet website can be slow — allow 10 min for booking process
8. Screenshot confirmation
```

**Alternative: Thai AirAsia (FD) direct HKT → CNX:**
```
1. Open: https://www.airasia.com
2. One-way | HKT → CNX | 18 Mar 2026
3. Thai AirAsia FD also direct, same 2h15m flight time
4. Price: $45–51 (slightly more than VZ but within budget)
5. Book directly on AirAsia.com for best price
```

**Skip: Thai Lion Air, Nok Air via Bangkok** — the BKK connection adds 3-4h travel time for only marginal savings. Not worth it.

### Output to Update

Append Leg 3 confirmation to: `/home/fortress/ralph/ralph-claude-code/staycation_26/data/flights_confirmed.md`

### Decision Point

- If Thai Vietjet: booked. If website fails (common on VZ), immediately pivot to Thai AirAsia.
- After this loop, ALL 4 LEGS ARE BOOKED.
- Proceed to Loop 8 (confirmation audit and backup options).

---

## LOOP 8 — Confirmation Audit & Backup Documentation

**GOAL:** Verify all 4 bookings are correct, complete, and accessible. Set up backup options in case any leg gets cancelled or disrupted. This is the final flights phase loop.

### Verification Checklist (run for each of the 4 bookings)

For each confirmed booking, verify:

```
[ ] Passenger name matches passport EXACTLY (middle names if required)
[ ] Date is correct (not accidentally booked wrong month/day)
[ ] Route is correct (origin and destination airport codes)
[ ] Flight number matches what was searched
[ ] Baggage selection matches decision from Loop 3
[ ] Price charged matches price shown during booking
[ ] Confirmation email received in inbox
[ ] Booking reference number noted and accessible offline
[ ] Check-in date noted (typically 24-48h before departure for LCCs)
```

### Backup Options to Document (do not book — just record)

Record these as fallback options in case of flight cancellation:

**Leg 1 Backup (HKG → DPS):**
```
Carrier: [second-cheapest option from Loop 1]
Price: $XXX
URL: [direct booking page]
Note: Can be booked same-day if primary cancelled
```

**Leg 4 Backup (CNX → HKG):**
```
Carrier: Thai AirAsia or Cathay Pacific (if HK Express cancels)
Price: $XXX
URL: [direct booking page]
Note: Cathay Pacific is the premium backup — reliable but $130–250
```

### Travel Insurance Check

```
Consider: single-trip travel insurance covering:
- Flight cancellation/delay (especially Leg 1 in 6 days)
- Medical evacuation from Thailand/Bali
- Lost baggage

Recommended: WorldNomads or AXA SmartTraveller
Price: ~$30-60 for 17-day Asia trip
Decision: buy or skip? [note: LCCs do not refund; insurance is the only safety net]

Check: https://www.worldnomads.com or https://www.axa-travel-insurance.com
```

### Check-In Schedule

Write this calendar reminder plan:

| Check-in Date | Leg | Carrier | Action |
|---------------|-----|---------|--------|
| 08.03.2026 | Leg 1 HKG→DPS | [Carrier] | Online check-in opens |
| 12–13.03.2026 | Leg 2 DPS→HKT | [Carrier] | Online check-in opens (24h before) |
| 17–18.03.2026 | Leg 3 HKT→CNX | Thai VZ or FD | Online check-in opens |
| 24–25.03.2026 | Leg 4 CNX→HKG | HK Express | Online check-in opens; use HKE app |

### Output File to Write

`/home/fortress/ralph/ralph-claude-code/staycation_26/data/flights_confirmed.md`

Finalize with complete section:

```
## FLIGHTS PHASE — COMPLETE ✅
## Summary
| Leg | Route | Date | Carrier | Ref | Price |
|-----|-------|------|---------|-----|-------|
| 1 | HKG→DPS | 09.03 | [X] | [REF] | $XXX |
| 2 | DPS→HKT | [13/14].03 | [X] | [REF] | $XXX |
| 3 | HKT→CNX | [18/19].03 | [X] | [REF] | $XXX |
| 4 | CNX→HKG | [25/26].03 | [X] | [REF] | $XXX |
| | **TOTAL** | | | | **$XXX** |

## vs. Budget
- Target: $299–$465
- Actual: $XXX
- Status: [UNDER / ON / OVER budget]

## Backup Options
### Leg 1 Backup: [carrier, price, URL]
### Leg 4 Backup: [carrier, price, URL]

## Travel Insurance
- Decision: [booked / skipped]
- If booked: provider, policy number, price

## Check-In Schedule
[dates listed above]

## Audit Sign-Off
- All 4 bookings verified: [YES]
- All confirmation emails received: [YES]
- Booking refs documented offline: [YES]
- FLIGHTS PHASE COMPLETE: [DATE TIME]
```

### Decision Point

- All 4 legs confirmed, verified, and documented → FLIGHTS PHASE COMPLETE.
- If any audit check fails: immediately contact carrier to correct (name errors must be fixed before departure — most LCCs charge $50-100 for name change or may require rebooking).
- If total exceeds $465: note overage, flag for accommodation budget adjustment.
- Hand off to: ACCOMMODATION PHASE (next ralph loop set).

---

## Summary — Complete Loop Execution Order

```
TODAY (03.03.2026 — URGENT):
  Loop 1   → Live price snapshot (20 min)
  Loop 1B  → Emergency alternatives IF prices spiked (15 min, conditional)
  Loop 2   → Booking sequence strategy (15 min)
  Loop 3   → Baggage strategy (20 min)
  Loop 4   → BOOK Leg 1 HKG→DPS (20 min) ← DO NOT DELAY
  Loop 5   → BOOK Leg 4 CNX→HKG (15 min)
  Loop 6   → BOOK Leg 2 DPS→HKT (15 min)
  Loop 7   → BOOK Leg 3 HKT→CNX (15 min)
  Loop 8   → Confirmation audit + backup doc (20 min)

TOTAL TIME: ~2.5 hours | All loops executable today
HARD DEADLINE: Leg 1 must be booked by 05.03.2026 at latest (seats will be scarce)
```

---

*Generated by ralph loops — staycation_26 FLIGHTS PHASE | 03.03.2026*
