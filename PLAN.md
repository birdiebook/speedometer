# Plan

Bandet: E1 klar · **[E2 pågår]** · E3

## E1 — Grunden

Logiken i `SpeedKit/` med tester, appen i `App/` enligt skissen, och CI.

Klart när:
- `test.yml` är GRÖNT på `ci-resultat` för senaste commit: turen, autopausen, sträckan, max, enheterna, skalans
  vinklar och formateringen prövas med påhittade prov (METOD M1–M8).
- `app.yml` är GRÖNT: appen kompilerar för simulatorn.
- Appen har de tre lägena (riding, paused, finding GPS), håll-in nollställer, skärmen hålls tänd och turen
  överlever att appen stängs (BESLUT B5, B6, B10).

## E2 — Till telefonen

- Ägaren: appen i App Store Connect (bundle-id `se.birdiebook.speedometer`) och hemligheterna i repots Actions.
- Appikonen (klar, BESLUT B12).
- `testflight.yml` grönt (BESLUT B13): bygge 1 uppladdat 2026-11-17, första försöket; bygge 2 samma kväll med rättelsen i METOD M1 och M3 (position utan fart
  är stillastående). Första provturen 2026-11-18 med bygge 2: appen fungerar, men visaren hoppade en gång i sekunden.
- **Bygge 3** uppladdat 2026-11-20 efter ägarens ja: 15 s innan finding GPS och paus efter 3 s utan fart även utan
  positioner (METOD M3), ingen PAUSED före första turen (BESLUT B15), och Trail (BESLUT B16): menyn (B14), spåret
  (METOD M9) och sidan (METOD M10, FORM.md). Kvar: provtur på cykeln. Tuna konstanterna i METOD M2–M3 och M9, och
  pröva att stänga Trail med ett svep nedåt (ett svep som börjar på spåret visar farten i stället).
  Provturen visade att spåret tappades med skärmen släckt.
- **Bygge 4** uppladdat 2026-12-02 efter ägarens ja (på macos-15 med Xcode 26.3; macos-latest fick ingen maskin): hela turen med skärmen släckt, utan startknapp (BESLUT B17, METOD M11). Provtur med
  telefonen låst i fickan, gärna med ett stopp på över 2 min: spåret ska vara helt utom en kort bit efter stoppet,
  och den blå platsmarkeringen ska försvinna en timme efter turen.
- **Bygge 5** uppladdat 2026-12-02 efter ägarens ja, ovanpå bygge 4: från första provturen en visare som glider i stället för att hoppa (METOD M2)
  och en fast skala som tänds efter hand, för cykel och bil i första hand (BESLUT B18, METOD M6). Gjort 2026-11-18
  men mergat först 2026-12-02. Provturer på cykel, i bil och på tåg; konstanterna i METOD M1–M3 tunas.
- **Bygge 6** uppladdat 2026-12-02 efter ägarens ja: GPS av direkt när appen stängs i appväxlaren, också mitt i en
  tur (BESLUT B17, METOD M11). Prova: stäng appen och se att den blå platsmarkeringen försvinner. Ligger den kvar,
  starta om telefonen en gång (iOS kan låsa markeringen efter en uppdatering medan GPS var på) och prova igen.
  2026-12-03 (ägaren): markeringen ligger kvar när kortet dras upp. Till nästa bygge: bakgrundsflaggorna är bara på
  medan GPS går och nollställs när den stängs av; en rapport på Apples forum (iOS 27) såg markeringen fastna med
  flaggorna kvar fast GPS var av.
- **Bygge 7** uppladdat 2026-12-03 efter ägarens ja: bakgrundsflaggorna bara på medan GPS går (BESLUT B17). Prova
  efter en omstart av telefonen: öppna appen, dra upp kortet i appväxlaren och se att den blå markeringen försvinner.
  Tryck inte på markeringen, det öppnar appen och slår på GPS.
  2026-12-03 (ägaren): samma fel i bygge 7. Till nästa bygge: ingen `CLBackgroundActivitySession`. Apple beskriver
  den som ett grepp på systemnivå som kan överleva appen och starta om den; utan den hålls platsen i bakgrunden av
  `allowsBackgroundLocationUpdates` och dör med appen.
- **Bygge 8** uppladdat 2026-12-03 efter ägarens ja: ingen `CLBackgroundActivitySession` (BESLUT B17). Prova efter
  en omstart av telefonen: dra upp kortet och se att markeringen försvinner, och gör en tur med skärmen släckt för
  att se att spåret fortfarande är helt.

## E3 — Publiceringen

- Skärmbilder, integritetsetiketten "Data Not Collected", granskningen.

## Senare, inte beslutat

- Farten på låsskärmen och i Dynamic Island (Live Activity), som kräver plats i bakgrunden (BESLUT B10).
- Samma teknik i Idunn för puls mot fart (BESLUT B1).
- Uppläsning av ny toppfart (ägarens idé 2026-11-17). Telefonens egen röst, inget nät. Läser toppen när farten
  slutat stiga i ett par sekunder ("Top speed 42"), högst var 30:e sekund och bara när max ökat minst 1 km/h sedan
  förra uppläsningen. Musik sänks medan rösten talar. Av från början; slås på i menyn (BESLUT B14). Byggs tillsammans med låsskärmen, eftersom båda kräver
  plats i bakgrunden. Efter första provturen.
