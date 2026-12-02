# Beslut

Varje beslut som formar appen: valt, bortvalt, kostnad och när det omprövas. Koden hänvisar med `// BESLUT Bn`.

## B1 — Egen app, ingen koppling till Idunn

Valt: en egen app i ett eget repo. Analysen av puls mot fart byggs senare in i Idunn, med samma teknik.
Bortvalt: att koppla ihop apparna (App Group eller HealthKit). Skäl: Speedometer rör ingen hälsodata och kan
därför stå som "Data Not Collected" i App Store; en koppling vore en ny väg för hälsodata.
Omprövas: om Idunn behöver något som bara den här appen har.

## B2 — Arbetsnamnet Speedometer

Valt: repot heter Speedometer och hemskärmen visar "Speedometer". Namnet i App Store är
"speedometer - minimalist" (ägaren 2026-11-17, när appen skapades i App Store Connect); det går att byta fram till
första publiceringen.

## B3 — Inget nät, inget konto, ingen reklam

Valt: appen har ingen nätverkskod, ingen analys och inga tredjepartsbibliotek. Platsen läses med tillståndet "When
In Use": medan appen är öppen, och i bakgrunden under en tur och en stund efter (BESLUT B17). Det som sparas är turens
tal (sträcka, tid, max) och spåret för den pågående turen (BESLUT B16), båda bara på telefonen; inget lämnar den.
Skäl: det är hela löftet, och det ger "Data Not Collected" i App Store, där Apple bara räknar data som skickas från
telefonen.
Ändrat 2026-11-20 (ägaren): tidigare sparades inget spår alls; spåret kom med Trail (BESLUT B16).

## B4 — Actions i det publika repot, ingen Codemagic

Valt: tester, appens bygge och TestFlight körs i repots GitHub Actions, som är gratis för publika repon även på
macOS. Bortvalt: Codemagic, vars 500 minuter i månaden delas med de andra apparna. Kostnad: koden är publik.

## B5 — Formen: en visare

Valt: en skärm med en visartavla (skissens variant A). Skalan går över 240°, i km/h eller mph (BESLUT B7), är
tätare ju högre farten är och tänds efter hand (BESLUT B18). En orange markering stannar vid turens högsta fart, så att max inte behöver ett eget fält. Under tavlan:
distance, time och avg. Lägena är riding, paused och finding GPS. Appen följer telefonens ljusa och mörka läge.
Visaren glider jämnt till varje ny fart, som i en bil som accelererar, i stället för att hoppa dit (ägaren
2026-11-18, efter första provturen; METOD M2).
Mätaren är appens enda skärm; det som kommer till ligger bakom menyn (BESLUT B14), som Trail (BESLUT B16).
Bortvalt: en båge (variant B) och en rullande skala (variant C). Skäl: visaren är det som ger känslan av en bil,
och ägaren valde den.

## B6 — Inga knappar

Valt: turen startar när du rullar och pausar när du står still (METOD M3). Håll in var som helst på skärmen för att
nollställa, med en känsel-signal. Skärmen hålls tänd medan appen är öppen. Bortvalt: start- och stoppknapp.

## B7 — Enheten följer telefonens region

Valt: km/h och km där telefonen mäter metriskt, mph och mi i USA och Storbritannien. Ingen inställning.

## B8 — Engelska i appen

Valt: all text i appen är på engelska, för en publik app. Svenska kan läggas till senare.

## B9 — iOS 17

Valt: iOS 17 som lägsta version, för att nå fler telefoner. Inget i första versionen kräver något nyare.

## B10 — Turen överlever att appen stängs

Valt: turens tal sparas på telefonen (UserDefaults) efter varje ändring och läses in när appen startar; bara håll-in
nollställer. Med appen i bakgrunden läses ingen plats, så turen står still då. Bortvalt: plats i bakgrunden i
första versionen (kräver "Always" eller en bakgrundsdeklaration, och mer att förklara i granskningen).
Omprövas: med fart på låsskärmen (Live Activity).
Ändrat 2026-11-20 (BESLUT B17): platsen läses vidare i bakgrunden, så att hela turen räknas med skärmen släckt.

## B11 — Systemets typsnitt, siffror med fast bredd

Valt: SF Pro, med siffror av fast bredd, så att talen inte hoppar i sidled. Skissen använde Inter bara för att
SF Pro inte finns på webben.

## B12 — Ikonen är tavlan

Valt: appikonen är visartavlan ur appen, förenklad så att den går att läsa i 60 px: svart botten, sju stora vita
streck och sex små grå, en vit visare kring 37 på skalan som slutar innanför strecken, navet och den orange
max-markeringen. Inga siffror. Ritas av `tools/ikon.py`, så att den går att ändra som kod.
Bortvalt: siffror och alla små streck, som blir brus i liten storlek.

## B13 — TestFlight i repots Actions

Valt: `testflight.yml` bygger, signerar och laddar upp på GitHubs macOS-maskiner (BESLUT B4), samma väg som
Idunns spegel. Den startas bara för hand från `main`, efter ägarens ja, och kräver grönt för samma commit i både
testerna och appens bygge. Hemligheterna (App Store Connect-nyckeln och signeringsnyckeln) ligger bara i repots
Actions-hemligheter och ges bara till stegen som behöver dem. Byggnumret är senaste TestFlight-bygget + 1.

## B14 — Allt utöver mätaren bakom en meny

Valt (ägaren 2026-11-17): det som kommer utöver mätaren, med uppläsningen av toppfart som första, samlas bakom en
hamburgarmeny: en diskret ikon i ett hörn som öppnar ett blad. Mätarskärmen förblir ren hur mycket som än läggs
till, och ingen ny knapp behövs per funktion. Ikonen läggs till först när menyn har något i sig; en tom meny byggs
inte. Ett kort tryck öppnar menyn, så den krockar inte med håll-in för att nollställa (BESLUT B6).
Bortvalt: en egen ikon per funktion på mätarskärmen, och inställningar i iOS Inställningar-app (för gömt).
Första raden i menyn blev Trail (BESLUT B16, 2026-11-20), så ikonen finns nu. Menyn är ett litet blad med en rad;
uppläsningen av toppfart blir nästa rad när den byggs.

## B15 — Ingen PAUSED före första turen

Valt (2026-11-17, efter bygge 2): när turen är tom (ny eller nollställd) visar skärmen bara 0 och enheten, utan
PAUSED och utan "Hold to reset". Orden syns först när det finns en tur som står still. Skäl: appen visade PAUSED
direkt när den öppnades, innan något cyklats, och det väckte frågan vad som var pausat.

## B16 — Trail: turens spår, ritat av farten

Valt (ägaren 2026-11-20, skissens ruta 2): en sida som ritar turens väg som en linje på tom botten, utan karta.
Norr är uppåt och linjen skalas så att hela turen fyller sidan (METOD M10). Färgen följer farten i appens egna
färger: grå när det går långsamt, orange när det går fort, med skalan från 0 till turens max, samma max som på
tavlan. Toppfarten markeras med tavlans orange triangel och sitt tal. Ett finger på linjen visar farten, sträckan och
tiden på den platsen, och resten av turen tonas ner. Bara den pågående turen ritas: håll-in på mätaren nollställer
turen och spåret tillsammans (BESLUT B6). Sidan öppnas från menyn (BESLUT B14) och stängs genom att svepa ner. Inga
knappar och inga inställningar. Där platsen inte lästs, ett GPS-avbrott eller GPS avstängd efter ett långt stopp
(BESLUT B17), ritas en prickad rak linje (METOD M9).
Spåret sparas i en fil på telefonen, undantagen från säkerhetskopian, och lämnar aldrig telefonen (BESLUT B3).
Bortvalt: en färgskala i regnbåge (ruta B: visar mer men bryter appens färger), alla turer ovanpå varandra (ruta C:
blir en karta över var man bor och rör sig över tid), en riktig karta under linjen (kartbilderna hämtas över nätet,
BESLUT B3) och tavlans skala 0–60 (en lugn tur blir nästan bara grå).
Omprövas: om alla turer (ruta C) önskas; då behövs ett beslut om hur länge spår sparas.

## B17 — Turen fortsätter med skärmen släckt

Valt (ägaren 2026-11-20, efter provturen med bygge 3: spåret tappades där skärmen var släckt): hela turen räknas med
skärmen släckt, utan startknapp. När appen går till bakgrunden läses platsen vidare, även om turen inte hunnit börja
rulla. Under ett stopp går GPS över till ett sparläge som mest använder mobilnät och wifi, och när telefonen rör sig
igen slår full GPS på och turen fortsätter av sig själv. GPS stängs av helt först efter en timme utan rullning i
bakgrunden (METOD M11). Samma tillstånd som förut,
"When In Use"; appen anger plats i bakgrunden (`UIBackgroundModes: location`), och iOS visar sin blå platsmarkering
medan den läser.
Skäl: en cykeltur görs ofta med telefonen låst i fickan eller i en hållare med musik framme, och då försvann bitar av
turen.
Kostnad: GPS är på under turen även med släckt skärm, och i sparläge upp till en timme efter; granskningen frågar
varför appen läser plats i bakgrunden (svaret: för att mäta en pågående cykeltur). Inget lämnar telefonen (BESLUT B3).
Bortvalt: en start- och stoppknapp (bryter BESLUT B6; glömd start ger ingen tur och glömt stopp GPS i timmar), att
stänga av GPS efter 10 minuter utan rullning (ett längre stopp bröt turen) och "Always" (onödigt och en större fråga
till användaren).
Ändrat 2026-12-02 (ägaren, efter bygge 5): stängs appen i appväxlaren (dras upp) stängs GPS av direkt, också mitt i
en tur, och turen sparas. Att gå till hemskärmen eller släcka skärmen fortsätter turen som förut.

## B18 — En fast skala som tänds efter hand

Valt (ägaren 2026-11-18; numrerat B18 när det mergades 2026-12-02, efter Trail och B17): appen görs i första hand för cykel och bil, men ska fungera även fortare. Skalan är fast,
som på vissa bilar: en siffra var 10:e km/h upp till 100 och var 20:e upp till 260, aldrig större glapp, och
avstånden krymper jämnt ju högre farten är (METOD M6). Som på Saabs nattpanel är bara delen upp till 100 km/h tänd
från början. När turen går fortare tänds nästa siffra vid slutet, och inget som redan syns flyttas. En
nollställning släcker dem igen. Över 260 km/h stannar visaren vid slutet och den stora siffran visar farten, så även
ett höghastighetståg fungerar.
Bortvalt, provat samma dag i simuleringar: en skala som byter steg (0–60, 0–120, 0–180 …), där hoppet från 60 till
120 blev för mycket, och en skala utan slut med siffrorna 100, 200 och 500, där glappen blev för stora. Också
bortvalt: en fast linjär skala och en inställning (BESLUT B6). Kostnad: cykelfarten får mindre vinkel än i bygge 2,
17° per tiotal i stället för 40°.
Omprövas: om skalan känns trång på cykeln.
