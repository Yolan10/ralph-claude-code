# Ralph Loops — Chiang Mai Phase
## Trip segment: ~19.03.2026 – ~25.03.2026 (6–7 nights)
## Written: 03.03.2026 | Time-to-arrival: 16 days

---

> SMOKE CONTEXT (read before every loop): Late March is the statistical peak of northern Thailand's
> burning season. AQI 150–300+ is normal. PM2.5 at 80 in early March and rising. Every loop below
> treats this as a hard constraint, not an advisory. Outdoor plans are contingent on same-day AQI.

---

## LOOP CM-1 — Accommodation: AC + HEPA air purifier (CRITICAL)

**GOAL:** Book a room that is verified to have both functioning AC and a HEPA air purifier in-room.
A room without a HEPA unit is unacceptable given AQI 150–300+. Prioritise Santitham or
Riverside/Wat Ket neighbourhoods. Budget: quality-staycation tier (no need to cheap out when
indoor air quality is a health issue for 6–7 nights).

**SEARCH QUERIES:**

1. Booking.com / Agoda: "Chiang Mai Santitham air purifier" — filter by: breakfast included,
   free cancellation, guest rating ≥8.5, dates 19–25 March 2026
2. Booking.com / Agoda: "Chiang Mai Riverside Wat Ket boutique hotel air purifier"
3. Airbnb: "Chiang Mai Santitham HEPA air purifier" — filter: entire apartment, dates 19–25 March
4. Hostelworld / Google Maps: "boutique guesthouse Chiang Mai Santitham" — read recent reviews
   for any mention of smoke / air quality / purifier
5. TripAdvisor Chiang Mai March 2026 reviews: search for "air purifier" in recent guest reviews
6. Direct search: "Chiang Mai hotel HEPA purifier burning season 2025 2026" — find travel forums
   (ThaiVisa, Lonely Planet Thorn Tree) where guests confirm specific properties

**ACTIONS:**

1. For every candidate property: go to the property listing and CTRL+F "air purifier" or "purifier"
   in the amenities list. If not listed, look for "air cleaner" or "Dyson" or "Xiaomi purifier" in
   review text.
2. If amenity is not confirmed in listing: send a direct message to the property (Booking.com
   message or Airbnb message) with exact text:
   > "Do you have a HEPA air purifier (not just AC) in the room? I am arriving during burning
   > season and need confirmed in-room air filtration. Which brand/model?"
   Only book after receiving confirmation.
3. Shortlist 3 candidates across two neighbourhoods (Santitham + Riverside/Wat Ket) before
   committing, so there is a fallback if the first doesn't respond.
4. Check check-in/check-out policy: aim for 14:00 check-in or negotiate early check-in (arrive
   from Phuket — likely afternoon/evening of 19 March).
5. Confirm 25 March checkout time allows departure to airport for evening flight to HKG.

**DECISION POINT:**

- If a property cannot confirm HEPA in writing: eliminate. Do not assume.
- If Santitham has no suitable confirmed property: move to Nimman (second tier) before giving up.
- If no property at all confirms HEPA: book the best-rated property AND budget for buying a
  portable air purifier (Xiaomi Mi Air Purifier 3H ~THB 2,500–3,500 at PowerMall or HomePro
  Nimman) on arrival Day 1. This is Loop CM-1B (see below).

**OUTPUT FILE:** `staycation_26/src/cm_accommodation.md`
Contents: property name, neighbourhood, confirmed amenities (AC + HEPA y/n, breakfast y/n),
price per night, booking reference, check-in/check-out times, cancellation policy, direct message
thread excerpt confirming air purifier.

---

## LOOP CM-1B — Contingency: portable HEPA purifier purchase (trigger only if CM-1 fails)

**GOAL:** If no confirmed HEPA room is bookable, identify and buy a portable HEPA purifier in
Chiang Mai on arrival Day 1 (19 March), and arrange to leave or sell it on departure Day 7 (25
March).

**SEARCH QUERIES:**

1. "Xiaomi Mi Air Purifier Chiang Mai HomePro" — locate nearest HomePro (Nimman area)
2. "Dyson air purifier Chiang Mai Power Buy" — Power Mall, Promenada, CentralFestival
3. "cheap portable HEPA purifier Chiang Mai" — Lazada/Shopee for same-day pickup listings
4. "second hand Xiaomi purifier Chiang Mai Facebook Marketplace" — buying used to resell

**ACTIONS:**

1. On morning of 19 March: Grab to HomePro Nimman or Power Mall before check-in.
   Buy Xiaomi Mi Air Purifier 3H (confirmed HEPA H13, ~1,000 sq ft capacity, ~THB 2,500–3,500).
2. Run purifier continuously in room, door/windows sealed, AC recirculate mode.
3. On 25 March before checkout: list on Facebook Marketplace Chiang Mai at 70% of purchase price
   OR offer to leave purifier with guesthouse in exchange for a discount/goodwill. Second-hand
   resale of Xiaomi in Chiang Mai is fast (nomad community).

**DECISION POINT:** If CM-1 succeeds with confirmed HEPA, skip this loop entirely.

**OUTPUT FILE:** Append a "contingency" section to `staycation_26/src/cm_accommodation.md`.

---

## LOOP CM-2 — AQI monitoring setup (CRITICAL — do before departure)

**GOAL:** Have a live, reliable AQI monitoring workflow operational before arriving in Chiang Mai.
Be able to check air quality on waking each morning to decide outdoor vs. indoor programme for
the day.

**SEARCH QUERIES:**

1. "IQAir Chiang Mai realtime AQI" — bookmark: https://www.iqair.com/us/thailand/chiang-mai
2. "AQICN Chiang Mai" — bookmark: https://aqicn.org/city/chiang-mai/
3. "AirVisual app iOS/Android" — IQAir's mobile app, most accurate for PM2.5 in SE Asia
4. "Chiang Mai burning season 2025 peak dates" — historical data to set expectations
5. "Thailand Air4Thai app" — official Thai government AQI app, has CMI station data

**ACTIONS (complete before 19 March):**

1. Install AirVisual (IQAir) app on phone. Set Chiang Mai as saved location. Enable daily
   notification at 06:30 (before planning day's activities).
2. Bookmark both iqair.com and aqicn.org pages for Chiang Mai in phone browser.
3. Save this decision table in phone notes or `cm_aqi_protocol.md`:

   | AQI (PM2.5) | Outdoor activity rule |
   |-------------|----------------------|
   | 0–100       | Normal — morning outdoor fine |
   | 101–150     | Caution — N95 mandatory outdoors, limit to 1h max |
   | 151–200     | Unhealthy — outdoor only with N95, max 30 min, skip Doi Inthanon |
   | 201–300     | Very Unhealthy — no unnecessary outdoor, temples only with N95 at 7 AM |
   | 300+        | Hazardous — full indoor day, reschedule everything |

4. Pack N95 masks (minimum 10 units for 7 days — 1–2/day outdoors). Buy in HKG before flying
   (3M 8210 or equivalent). Chiang Mai pharmacies stock them but deplete fast in peak season.
5. Check Chiang Mai AQI on morning of 19 March before flying (from Phuket). If AQI >250, reassess
   Doi Inthanon day trip plan immediately.
6. Note: Chiang Mai AQI is typically best 06:00–08:00 (cooler air, less burning activity). Plan
   ALL outdoor activities in this window if possible.

**DECISION POINT:**

- If AQI is consistently >250 across the stay: consider shortening Chiang Mai segment and adding
  1–2 nights to Phuket or departing HKG early. This is an extreme contingency but should be
  decided on Day 2 at the latest, not Day 5.

**OUTPUT FILE:** `staycation_26/src/cm_aqi_protocol.md`
Contents: bookmarked URLs, app setup notes, decision table, N95 packing checklist.

---

## LOOP CM-3 — Day-by-day itinerary (7 days, smoke-adaptive)

**GOAL:** Build a realistic day-by-day plan for 19–25 March that: (a) puts all outdoor activity
before 09:00 AM; (b) fills afternoons with quality indoor venues (cafes, coworking, cooking
class, spa); (c) has an AQI-contingent version for each outdoor segment; (d) protects the Sunday
22 March Walking Street as a fixed anchor.

**SEARCH QUERIES:**

1. "Chiang Mai Santitham best cafes indoor 2025 2026" — identify 4–5 quality cafes with good
   indoor air (AC essential) for afternoon work/reading sessions
2. "Akha Ama Coffee Chiang Mai opening hours location" — confirm still open and location
3. "Ristr8to Nimman espresso bar opening hours" — confirm hours
4. "Thai Farm Cooking School Chiang Mai booking March 2026" — check availability and booking
5. "Wat Umong forest temple Chiang Mai morning AQI" — any local reports on smoke there
6. "Chiang Mai Sunday Walking Street Ratchadamnoen March 2026" — confirm dates/hours
7. "Chiang Mai Night Bazaar Galare Food Centre open March" — confirm hours
8. "Chiang Mai spa best indoor Santitham Nimman" — identify 2–3 reputable spas

**DRAFT ITINERARY:**

### Day 1 — Wednesday 19 March (arrival day)
- Arrive from Phuket (check flight time — likely afternoon departure, evening arrival)
- Grab from CMI airport to accommodation (~THB 150–250, 30 min)
- Check in; run HEPA purifier immediately; seal windows
- Evening only: short walk to nearest local restaurant for khao soi or pad see ew (stay close,
  get bearings). N95 on outdoors.
- Buy water, snacks, confirm local SIM is working (DTAC or AIS — see Loop CM-6)
- Indoor evening: review itinerary, check tomorrow's AQI forecast

### Day 2 — Thursday 20 March (temple morning + cooking class)
- 06:30: Check AQI. If ≤150: proceed outdoor morning. If >200: skip temples, go direct to
  coffee + cooking class.
- 07:00–09:00: Temple circuit (N95 mandatory) — Wat Chedi Luang → Wat Phra Singh → Wat Umong.
  Max 2h total outdoors. These are all within 10–15 min Grab of Santitham.
- 09:30: Breakfast at local shop near Old City
- 10:30–14:30: Thai Farm Cooking School (fully indoors for cooking portion, short market walk
  with N95). Pre-book: 1,000–1,500 THB. Depart 07:00 shuttle or arrange Grab.
- 14:30–18:00: Return to room; HEPA purifier; rest or read
- 18:00–20:00: Nimman cafe circuit — Ristr8to or Graph Cafe (indoor, AC)
- AQI contingency: if AQI >200 all day, cancel morning temples entirely; do cooking class AM,
  afternoon full indoor cafe/rest

### Day 3 — Friday 21 March (riverside slow day)
- 07:00: Check AQI
- 07:30–09:00: Riverside walk (N95) — Charoenrat Road, Ping River embankment. Short (1h max),
  Woo Cafe or The Gallery for breakfast. Riverside area often slightly cleaner air than Old City.
- 09:30–12:00: Coffee + reading/work at Woo Cafe or The Gallery (both have good indoor seating)
- 12:00–14:00: Lunch at riverside restaurant (sit inside with AC)
- 14:00–17:00: Afternoon spa session. Book in advance: 1h traditional Thai massage + 1h foot
  massage (~400–600 THB). Fully indoor.
- 17:00–19:00: Return, rest, HEPA purifier
- 19:00–21:00: Chiang Mai Night Bazaar + Galare Food Centre dinner (N95 outdoors, eat inside
  Galare). Traditional music performance during dinner.
- AQI contingency: if AQI >200, cancel riverside walk; start day at indoor cafe at 09:00

### Day 4 — Saturday 22 March (slow / buffer day)
NOTE: Sunday Walking Street is tomorrow (22 March is actually the Sunday — see anchor below).
Wait — 22 March 2026 is a Sunday. Correct:
- Day 4 is Saturday 21 March (swap days 3 and 4 if needed based on arrival)
- The Walking Street anchor is SUNDAY 22 MARCH.

Revised:
- Saturday 21 March = Riverside slow day (as Day 3 above)
- Sunday 22 March = Walking Street day (as Day 4 below)

### Day 4 — Sunday 22 March (WALKING STREET ANCHOR — fixed)
- 07:00: AQI check. This day is partially protected — Walking Street is 16:00–midnight and
  takes place outdoors but AQI often drops slightly in evening on still nights. N95 essential.
- 07:30–09:30: Optional early morning — Akha Ama Coffee (opens 08:00), indoor coffee + slow
  morning reading. No outdoor commitment this morning — save energy for evening.
- 10:00–13:00: Meditation/monk talk at Wat Suan Dok (free, or 1-day program ~300 THB). Indoor
  hall, calm, culturally significant. Good indoor activity on AQI variable days.
- 13:00–15:30: Lunch + rest at accommodation. HEPA purifier on. Nap if needed.
- 15:30–16:00: Walk or Grab to Ratchadamnoen Road (Walking Street starts 16:00). Arrive 16:00–
  16:30 — BEST time for browsing before peak crowd. N95 mandatory.
- 16:00–20:00: Sunday Walking Street. Buy Thai crafts, eat street food (choose cooked-to-order
  stalls, avoid raw items). Stay as long as comfortable — air quality is variable outdoors.
- 20:00–21:00: Post-market dinner indoors nearby or return to Santitham local restaurant
- AQI contingency: if AQI >300 at 15:30, reduce Walking Street visit to 45 min max with N95
  or skip entirely and do indoor dinner + Night Bazaar (covered sections only).

### Day 5 — Monday 23 March (Doi Inthanon day trip — AQI CONTINGENT)
SEE LOOP CM-4 for full planning. This day is the most AQI-sensitive.
- IF AQI at CMI ≤150 at 06:00: proceed with Doi Inthanon (depart 07:00)
- IF AQI 151–200: proceed but wear N95 all day outdoors; reduce hike time
- IF AQI >200: CANCEL Doi Inthanon. Activate indoor contingency day:
  - Full day coworking at CAMP (Maya Mall) or Wuang Kaew (WeWork-style space, Nimman)
  - Thai massage in afternoon
  - Reschedule any remaining activities from earlier days

### Day 6 — Tuesday 24 March (final full day — flex / catch-up)
- 07:00: AQI check
- Morning: whatever outdoor activities were cancelled earlier due to AQI — temples, river walk,
  or park. If all previous days were good, use this as a slow cafe day.
- 10:00–13:00: Final cafe circuit — any remaining from Nimman list
- 13:00–15:00: Lunch + begin packing
- 15:00–18:00: Laundry pickup or coin laundry run (see Loop CM-5)
- 18:00–20:00: Final dinner at a sit-down restaurant. Khao Soi as farewell dish.
- 20:00: Return to accommodation. Finish packing. Review departure logistics (Loop CM-6).

### Day 7 — Wednesday 25 March (departure)
- See Loop CM-6 for all departure logistics.
- Morning: checkout, Grab to CMI airport, depart for HKG.

**OUTPUT FILE:** `staycation_26/src/cm_itinerary.md`
Contents: full day-by-day schedule with AQI contingency versions for each day, venue names,
opening hours, booking requirements flagged.

---

## LOOP CM-4 — Doi Inthanon day trip (guide + driver booking)

**GOAL:** Book a private guide/driver for Doi Inthanon National Park for Monday 23 March 2026.
Depart 07:00 from accommodation. Return by 17:00–18:00. This is the single full-day excursion
of the Chiang Mai segment and must be confirmed in advance (guides book up in high season).

**CONTEXT:** Doi Inthanon is 58 km SW of Chiang Mai. Thailand's highest peak (2,565m). Key sites:
Kew Mae Pan nature trail (the best hike, requires guide on-site), twin royal pagodas (Naphamethinidon
and Naphaphonphumisiri), Wachirathan and Sirithan waterfalls, hill tribe village (Ban Mae Klang Luang).
At 2,500m elevation, air quality is SIGNIFICANTLY better than Chiang Mai city — mountain air above
the inversion layer. This makes Doi Inthanon the best outdoor day of the trip from an AQI perspective,
but only if Chiang Mai valley AQI is low enough to make the 2h drive bearable.

**SEARCH QUERIES:**

1. "Doi Inthanon private day trip Chiang Mai March 2026 driver guide booking"
2. "Doi Inthanon private car hire Chiang Mai TripAdvisor" — read recent reviews (2025/2026)
3. "Doi Inthanon tour small group GetYourGuide Viator March 2026" — compare small group vs private
4. "Kew Mae Pan trail guide required March 2026" — confirm if ranger guide required (it is, book
   separately at park entrance ~THB 200–300)
5. "Doi Inthanon national park entrance fee 2026" — foreigner rate (currently ~THB 300, confirm)
6. "Chiang Mai to Doi Inthanon Grab" — check if Grab operates this route (usually no — need
   private hire)

**ACTIONS:**

1. Identify 2–3 reputable operators/drivers. Options:
   - Viator / GetYourGuide: search "Doi Inthanon private day trip" — filter by ≥4.5 stars and
     2025/2026 recent reviews. Private tour ~USD 40–80 per person.
   - Local driver via accommodation: ask guesthouse/hotel for recommended driver, negotiate
     ~THB 1,500–2,500 for private car full day (often cheaper, ask for name + phone number of
     driver).
   - Facebook group "Chiang Mai Expats" or "Digital Nomads Chiang Mai" — post request for
     recommended private drivers for Doi Inthanon. Typically 5–10 responses within hours.
2. Book by 10 March 2026 (13 days before). Send booking confirmation or keep driver WhatsApp/
   LINE contact in `cm_doi_inthanon.md`.
3. Confirm: pickup time (07:00 from accommodation address), return time (17:00–18:00 target),
   what is included (entrance fees, Kew Mae Pan guide fee, lunch stop), payment terms.
4. Pack for the day: N95 masks (even though mountain air is better, drive through valley needs
   mask), layers (summit is 10–15°C colder than Chiang Mai city), water 1.5L, snacks, sunscreen.
5. Confirm AQI morning of 23 March at 05:30. Go/No-go decision by 06:30.
   - If cancelling: WhatsApp/LINE driver immediately. Reputable operators have 24h cancellation
     policy — confirm this at booking time.

**LOGISTICS ON THE DAY:**

- Depart: 07:00 sharp (early start beats mid-morning crowds at waterfalls)
- 09:00: Wachirathan Waterfall (first stop, most accessible, great before crowds)
- 10:00: Sirithan Waterfall (smaller, quieter)
- 11:00: Royal twin pagodas — arrive before tour buses (they arrive ~11:30–12:00)
- 12:00: Lunch at Doi Inthanon restaurant or hill tribe village
- 13:30: Kew Mae Pan nature trail (with ranger guide ~2.5h, 3.5 km loop, mist forest, orchids)
  NOTE: trail sometimes closed for maintenance — confirm with operator before booking Kew Mae Pan
  specifically
- 16:00: Depart for Chiang Mai
- 17:30–18:00: Return to accommodation

**DECISION POINT:**

- If AQI at CMI is >200 on morning of 23 March: cancel. Do not drive 2h through heavy smoke.
  Re-activate the indoor contingency from Loop CM-3 Day 5.
- If Kew Mae Pan trail is closed: substitute with Ang Ka Luang nature trail (shorter, boardwalk,
  no guide required) + extra time at pagodas.

**OUTPUT FILE:** `staycation_26/src/cm_doi_inthanon.md`
Contents: operator name, booking confirmation number, driver name + LINE/WhatsApp contact, pickup
time, itinerary, cancellation policy, packing checklist, AQI go/no-go protocol.

---

## LOOP CM-5 — Laundry logistics

**GOAL:** Plan laundry runs for the Chiang Mai segment so clean clothes are available for the
full stay (including the Walking Street evening on 22 March and departure day on 25 March).

**CONTEXT FROM RESEARCH:**
- Drop-off laundry is on virtually every corner in Chiang Mai
- Price: 40–60 THB/kg (cheapest of the three destinations)
- Em's Laundry: Chang Klan Rd + Nimman Soi 6, from 50 THB/kg, free same-day pickup/delivery
- WashDrop (washdrop.com): app-based, free collection + delivery anywhere in city
- Coin laundry options: Otteri, Clean Pro — 10–50 THB/wash, 10 THB/10min dry

**SEARCH QUERIES:**

1. "WashDrop app Chiang Mai 2026" — confirm app is still operational, download before arrival
2. "Em's Laundry Nimman Soi 6 opening hours 2026" — confirm hours and current pricing
3. "coin laundry near Santitham Chiang Mai" — identify nearest coin laundry to planned accommodation
4. "Otteri coin laundry Chiang Mai locations" — find nearest location

**ACTIONS:**

1. Download WashDrop app before arrival (or in Chiang Mai on Day 1). Set up account.
   This is the primary method — free pickup and delivery to the room means zero outdoor exposure
   during high-AQI periods (aligns with smoke strategy).
2. Planned laundry schedule:
   - Run 1: Morning of Day 3 (Friday 21 March) — drop bag with WashDrop pickup (or hand to
     guesthouse). Receive back same day by evening. Covers clothes worn Days 1–3.
   - Run 2: Morning of Day 6 (Tuesday 24 March) — final run before departure. Covers Days 4–6.
     Same-day service means clothes are back by 18:00, dry and folded for packing.
3. For delicate items (merino wool, technical fabric): hand-wash in room sink with travel detergent.
   Hang on AC unit or in bathroom — dry overnight. Do NOT send these through drop-off service.
4. Budget: approximately 2 runs x ~1.5 kg each x 50 THB/kg = ~THB 150 total. Negligible.
5. Departure day packing: ensure Run 2 is collected before 18:00 on 24 March so nothing is still
   at laundry on departure morning.

**DECISION POINT:**

- If WashDrop is not operational: use Em's Laundry Nimman Soi 6 as fallback (walk-in, same-day).
- If guesthouse offers in-house laundry service at comparable price: use that for convenience.

**OUTPUT FILE:** Append a "Laundry Plan" section to `staycation_26/src/cm_itinerary.md`
(no separate file needed — it's 10 lines).

---

## LOOP CM-6 — Departure logistics (Chiang Mai → HKG)

**GOAL:** Plan and confirm all logistics for departure on 25 March 2026 from Chiang Mai (CMI)
back to Hong Kong (HKG). Ensure smooth checkout, transport to airport, and flight.

**SEARCH QUERIES:**

1. "Chiang Mai CMI airport to Hong Kong HKG flights March 25 2026" — check available flights:
   - Cathay Pacific (direct if available, unlikely — usually via BKK)
   - Thai Airways BKK connection
   - Hong Kong Airlines
   - AirAsia (BKK connection)
   - Bangkok Airways (BKK connection — quieter Suvarnabhumi terminal)
   Preferred: morning or early afternoon departure from CMI to allow connection time at BKK.
   Avoid tight connections at BKK Suvarnabhumi (<90 min).
2. "Grab CMI airport Chiang Mai fare estimate Santitham" — confirm Grab operates CMI route
   (it does) and typical fare (~THB 150–250, 25–35 min)
3. "Chiang Mai airport terminal layout 2026" — CMI has one terminal, small, no navigation issues
4. "CMI airport Thai immigration queue times" — departure is straightforward (domestic terminal
   for BKK connection, international terminal for direct flights)
5. "AirAsia / Bangkok Airways CMI check-in bag drop time" — confirm how early to arrive
   (typically 90 min for domestic, 2h for international)

**ACTIONS:**

1. Book CMI–HKG flight by 07.03.2026 (16 days out — prices rise sharply closer to date).
   Recommended routing: CMI → BKK (Bangkok Airways or Thai) → HKG (Cathay Pacific or
   Hong Kong Airlines). Target: CMI departure no earlier than 09:00 (allows comfortable morning
   checkout), arrive HKG by 20:00 ideally.
2. Save booking confirmation to `cm_departure.md` with: flight numbers, departure times, booking
   reference, baggage allowance, online check-in window.
3. Departure day protocol (25 March):
   - 06:30: Wake up. Final AQI check (academic — already leaving, but good habit).
   - 07:00: Breakfast in room or at hotel if included.
   - 07:30: Finish packing. Verify laundry from Run 2 is packed (collected previous evening).
   - 08:00: Checkout. Store luggage with hotel if needed for early departure.
   - 08:30 or T-2h before flight: Open Grab app. Book Grab to CMI airport.
     Ride: ~25–35 min. Fare: ~THB 150–250. Book in advance via Grab scheduled ride if available.
   - At CMI: check in, drop bag, clear immigration. CMI is small — 60 min pre-flight is
     comfortable for domestic connection flights; 90 min for international.
4. Packing checklist for departure (add to `cm_departure.md`):
   - [ ] All laundry collected (Run 2 from 24 March evening)
   - [ ] HEPA purifier — if bought under CM-1B: sold/gifted/listed on Facebook Marketplace
   - [ ] N95 masks — remaining stock in carry-on (not checked bag, needed in transit)
   - [ ] Thai SIM removed from phone (keep or dispose — cannot roam to HK)
   - [ ] Power adapters (Thailand uses Type A/B/C, HK uses Type G — ensure UK adapter packed)
   - [ ] Any purchased items at Walking Street: fragile items in checked bag with clothing padding
5. Confirm online check-in: most carriers open 24–48h before departure. Check in online the
   night of 24 March to confirm seat, avoid airport queue.

**DECISION POINT:**

- If no direct/reasonable connection CMI–HKG found for 25 March: consider BKK overnight on
  24 March (adds complexity but more flight options). This is a last resort — check flights now.
- If flight is cancelled or severely delayed: Bangkok Airways and Thai both have lounges at CMI
  and good rebooking support. Keep Cathay Pacific app installed for HKG-side rebooking.

**OUTPUT FILE:** `staycation_26/src/cm_departure.md`
Contents: flight itinerary, booking references, Grab booking protocol, departure day schedule
minute-by-minute, packing checklist.

---

## LOOP CM-7 — Local SIM + connectivity

**GOAL:** Ensure mobile data connectivity for the Chiang Mai segment. Critical for: Grab rides,
AQI app (IQAir), WashDrop app, maps, and general communication.

**CONTEXT:** May have a SIM from Thailand if Phuket segment used one (Phuket is also Thailand).
If so, the same SIM works in Chiang Mai — no action needed beyond confirming data balance.

**SEARCH QUERIES:**

1. "AIS vs DTAC vs True Move Thailand tourist SIM 2026 Chiang Mai coverage"
2. "Thailand tourist SIM airport HKT Phuket 7 day validity" — check if SIM bought in Phuket
   still has data balance and validity through 25 March

**ACTIONS:**

1. If same-country SIM from Phuket: check balance and top up if needed before or at CMI airport
   on arrival. AIS and DTAC have airport counters at CMI.
2. If no Thai SIM yet (if roaming from Phuket): buy AIS Tourist SIM at CMI airport on arrival.
   - AIS SIM: ~THB 299–349 for 15–30 days, 30–50 GB. Best coverage in northern Thailand.
   - Counter at CMI arrivals — open until ~22:00.
3. Confirm IQAir app has data access (not just WiFi) so AQI monitoring works walking outside.

**DECISION POINT:** This loop is 15 minutes of work. Complete it before or immediately on arrival.

**OUTPUT FILE:** Append to `staycation_26/src/cm_accommodation.md` (connectivity notes section).

---

## EXECUTION ORDER AND DEPENDENCIES

```
IMMEDIATELY (by 07.03.2026):
  CM-2  →  Setup AQI monitoring + pack N95 (no dependencies)
  CM-4  →  Book Doi Inthanon driver NOW (guides book up fast, 16 days out)
  CM-6  →  Book CMI–HKG flight NOW (prices rising, do before CM-1)

BY 10.03.2026:
  CM-1  →  Book accommodation (requires knowing check-in/out from CM-6 flight)
  CM-1B →  Trigger only if CM-1 fails to confirm HEPA

BY 15.03.2026:
  CM-3  →  Finalise day-by-day itinerary (requires CM-1 address for Grab estimates)
  CM-7  →  Check/arrange SIM continuity

ON ARRIVAL (19.03.2026):
  CM-7  →  Confirm SIM working, top up if needed
  CM-1B →  If triggered: buy HEPA purifier Day 1 AM

RUNNING THROUGHOUT STAY:
  CM-2  →  AQI check every morning 06:30 — gate for all outdoor activity
  CM-5  →  Laundry Run 1: morning of 21 March | Run 2: morning of 24 March

DEPARTURE DAY (25.03.2026):
  CM-6  →  Execute departure protocol
```

---

## SMOKE DECISION TREE (quick reference card — print or save to phone)

```
EVERY MORNING in Chiang Mai — open IQAir app:

AQI 0–100:   GREEN  → full outdoor plan, N95 optional
AQI 101–150: YELLOW → outdoor fine with N95, limit to 90 min continuous
AQI 151–200: ORANGE → temples at 07:00 with N95 ONLY, no midday outdoor
                       Doi Inthanon: PROCEED but N95 all day
AQI 201–300: RED    → no outdoor except 07:00 temple max 30 min with N95
                       Doi Inthanon: CANCEL, activate indoor contingency
AQI 300+:    PURPLE → full indoor day, do not open windows
                       Doi Inthanon: CANCEL
                       Consider early departure to HKG if >300 for 3+ days
```

---

*End of ralph_loops_chiangmai.md*
*Next: ralph_loops_phuket.md and ralph_loops_bali.md for other segments*
