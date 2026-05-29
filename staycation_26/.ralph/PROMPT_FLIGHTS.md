# RALPH LOOP — FLIGHTS AGENT (PASS 2 — DEEP BOOKING DRILL)
## Project: Staycation 26 | HKG→DPS→HKT→CNX→HKG | 09-26 March 2026

Previous pass completed. Output is at `logs/loop_flights_output.md` and `data/flights_live_prices.md`.
Read both files first, then do a DEEPER pass focused on exact booking URLs and final decision.

## YOUR MISSION THIS PASS

### LOOP 4 — Direct Airline URL Verification
For each leg, find the EXACT direct booking URL on the airline's own site:
- LEG 1 HKG→DPS: Search "HK Airlines book flight HKG DPS March 9 2026" and "Vietjet HKG DPS March 9 2026"
- LEG 2 DPS→HKT: Search "Scoot flights DPS HKT March 13 2026 book"
- LEG 3 HKT→CNX: Search "Thai Vietjet HKT CNX March 18 2026 thaivietair.com"
- LEG 4 CNX→HKG: Search "HK Express CNX HKG March 25 2026 hkexpress.com"

Find: direct booking URLs, current advertised fares, any promo codes active.

### LOOP 5 — Price Alert & Comparison
Search Google Flights price history for each leg:
- "Google Flights HKG DPS price history March 2026"
- "is HKG to Bali cheap now March 2026"
- Check if any leg has a flash sale running right now

### LOOP 6 — Baggage Policy Final Confirmation
Search current baggage policies for carry-on only strategy:
- "HK Airlines carry on baggage policy 2025 2026 kg"
- "Thai Vietjet carry on 7kg policy 2025"
- "Scoot carry on baggage allowance 2025 TR"
- "HK Express carry on UO 7kg 2026"
Confirm: can ALL 4 legs be done with 7kg carry-on at base fare? Any gotchas?

### LOOP 7 — Final Booking Decision Sheet
Based on all research, write a FINAL BOOKING DECISION:
- BOOK NOW: exact carrier, fare type, bag allowance, booking URL per leg
- TOTAL: cheapest combination in USD
- ORDER: which to book first (most urgent → least urgent)
- WARNINGS: any price spike, seat availability concern, connection time risk

Append findings to `logs/loop_flights_output.md` under section "## PASS 2 — DEEP BOOKING DRILL"
Also update `src/flights_booking_plan.md` with the final booking sheet.

## STATUS REPORTING
```
RALPH_STATUS:
STATUS: COMPLETE
EXIT_SIGNAL: true
WORK_TYPE: research
FILES_MODIFIED: logs/loop_flights_output.md, src/flights_booking_plan.md
```
