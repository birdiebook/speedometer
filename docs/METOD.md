# Metod

Varje mätning, algoritm och konstant, med källa och källans status: mätt · standard · forskning · antagande.
Koden hänvisar med `// METOD Mn`. En konstant utan rad här är en bugg.

## M1 — Positionen och farten ur GPS

Två nivåer. **Position:** `horizontalAccuracy` är minst 0 och högst **100 m**; då vet telefonen var den är, även
inomhus på wifi. **Giltig fart:** `CLLocation.speed` (m/s) är minst 0, `speedAccuracy` är minst 0 och högst
**3 m/s**, och `horizontalAccuracy` är högst **30 m**. Apple anger att farten är ogiltig när `speed` eller
`speedAccuracy` är negativ. Bara giltig fart räknas in i sträcka, tid och max.
Status: Apples dokumentation för fälten (standard); gränserna är antaganden.
Mätt 2026-11-17, första bygget på telefonen: inomhus och stilla gav iOS position men ingen giltig fart, och
appen stod kvar på finding GPS fast GPS fungerade. Därför de två nivåerna; gränsen för fartens noggrannhet höjdes
samtidigt från 2 till 3 m/s, så att en sämre men användbar fart inte pausar turen mitt i farten. Simulatorn
(`simctl location`) ger `speedAccuracy` −1 i varje prov, så den riktiga vägen prövas på telefonen.

## M2 — Utjämningen och visarens rörelse

Den visade farten jämnas ut exponentiellt med tidskonstanten **τ = 1,0 s**: `v ← v + α (rå − v)` med
`α = 1 − e^(−Δt/τ)`.

Visaren glider sedan till varje nytt värde i stället för att hoppa dit. Varje ändring fördelas jämnt över **1,0 s**,
ungefär tiden till nästa GPS-prov, med mjuk start och mjukt slut på **0,4 s**: visarens fart stiger jämnt, håller
och sjunker jämnt (en trapets), så rörelsen har inga knyck. Ett glid tar 1,4 s, och kommer ett nytt värde under
tiden läggs glidningarna ihop. Vid jämn acceleration blir stegen lika stora, och då vrider sig visaren med jämn fart
hela tiden mellan proven, som i en bil. Den hamnar aldrig utanför värdena den fått, och alltså aldrig förbi
max-markeringen. Den stora siffran och max-markeringen följer samma rörelse, så att de alltid visar samma sak som
visaren. Priset är att visaren ligger i snitt 0,7 s efter den utjämnade farten.
Status: antagande; tunas på cykeln. Mätt 2026-11-18, första provturen (bygge 2): med en kort fjäder (0,35 s) var
visaren framme på en tredjedel av sekunden och stod sedan still till nästa prov, så den hoppade en gång i sekunden.

## M3 — Autopausen

Turen pausar när den utjämnade farten varit under **0,8 m/s** (2,9 km/h) i **3 s**, och fortsätter när den
når **1,4 m/s** (5 km/h). Glappet mellan gränserna hindrar att den slår fram och tillbaka vid låg fart.
En position utan giltig fart (M1) betyder stillastående: turen pausar med visaren på 0. Under färd hålls farten
kvar i upp till **3 s** utan giltig fart (ett kort avbrott), sedan pausar turen, även om inga positioner kommer
alls (en tunnel). Kommer ingen position på **15 s** räknas det som att GPS saknas: farten visas inte och turen
står still. Status: antagande. Mätt 2026-11-17 med bygge 2: inomhus kom positionerna glest, och med 5 s växlade
skärmen mellan paused och finding GPS; därför 15 s.

## M4 — Sträckan och tiden

Sträckan är summan av rå fart × Δt över prov medan turen rullar; tiden är summan av Δt. Δt räknas högst som
**3 s**, så att ett glapp i GPS inte lägger till sträcka som inte mätts. Snittet är sträcka / tid.
Status: antagande. Farten (Doppler) ger mindre brus än avstånd mellan positioner vid låg fart.

## M5 — Max

Max är den högsta utjämnade farten under turen, så att en enstaka topp i GPS inte fastnar som max.
Status: antagande.

## M6 — Skalan

240° från −120° till +120° (0° rakt upp, medurs). Skalan är fast och ritad i km/h: en siffra var **10:e** km/h upp
till **100** och var **20:e** upp till **260**. Avstånden krymper jämnt ju högre farten är: ett tiotal tar **17°**
vid 0–10 och smalnar jämnt till **15°** vid 90–100, ett tjugotal tar **11°** vid 100–120 och smalnar jämnt till
**9°** vid 240–260, sammanlagt 240°. Mellan två siffror står farten jämnt fördelad. Små streck var **2:a** km/h upp
till 100 och var **5:e** därefter. I mph står siffrorna 0–60 var 10:e och 80–160 var 20:e, där samma fart står på
km/h-skalan, med små streck var 2:a mph upp till 60 och var 5:e därefter. Bara delen upp till den lägsta siffran som
rymmer turens max, eller farten om den är högre, är tänd, och minst upp till **100 km/h** (**60 mph**). När turen går
förbi tonas nästa siffra in på **0,6 s**; inget som redan syns flyttas. En nollställning släcker dem igen
(BESLUT B18). Över 260 km/h (160 mph) stannar visaren vid slutet, och den stora siffran visar ändå farten.
Status: antagande, efter Saabs hastighetsmätare och ägarens önskemål 2026-11-18; tunas på telefonen.

## M7 — Avrundningen

Den stora siffran visas som heltal. Sträckan och snittet med en decimal. Tiden som `m:ss` under en timme, annars
`h:mm:ss`. Decimaltecken och tal följer appens engelska text (punkt). Status: antagande.

## M8 — Enheterna

1 km/h = 1/3,6 m/s; 1 mph = 0,44704 m/s; 1 mi = 1 609,344 m. Status: standard (definitionerna).

## M9 — Spåret

Medan turen rullar (M3) och provet har giltig fart (M1, alltså `horizontalAccuracy` högst 30 m) kan provet bli en
punkt i spåret: latitud, longitud, den utjämnade farten (M2) och turens sträcka och tid i det ögonblicket (M4), så
att fingret på spåret visar samma tal som mätaren. En ny punkt läggs till först när den ligger minst **10 m** från
förra punkten. Ligger den mer än **5 gånger** det avståndet bort (50 m från början) räknas sträckan emellan som ett
glapp, ett GPS-avbrott eller GPS avstängd efter ett långt stopp (M11), och ritas prickad. Blir det fler än **20 000** punkter tas varannan
bort och minsta avståndet fördubblas, så att filen hålls liten även på en lång tur. Avstånd räknas i en lokal plan
projektion (ekvirektangulär, jordens radie **6 371 000 m**), som räcker för en cykeltur. Spåret skrivs till fil var
**30:e s** och när appen lämnar förgrunden. Status: antaganden; 10 m och glappets gräns tunas på cykeln. Vid 60 km/h
och ett prov i sekunden ligger två punkter normalt högst 27 m isär, så 50 m är ett avbrott på minst ett par sekunder.

## M10 — Spårets bild

Samma plana projektion som M9, kring mitten av spårets ytterkanter, med norr uppåt och lika skala i båda led. Skalan
väljs så att hela spåret ryms; spåret räknas som minst **300 m** brett och högt, så att en kort tur och GPS-brus inte
förstoras upp. Färgen: medelfarten mellan två punkter delas med turens max (M5) och delas in i **10** lika steg, var
och ett med en färg i FORM.md. Fingret väljer den punkt som ligger närmast på skärmen. Status: antaganden, ur skissen.

## M11 — Platsen i bakgrunden

I förgrunden är GPS alltid full: bästa noggrannhet och varje prov. När appen går till bakgrunden (skärmen släckt eller
en annan app framme) fortsätter den, även om turen inte hunnit börja rulla. Tiden utan rullning räknas från det
senaste av: senaste provet som rullade (M3), när appen gick till bakgrunden och senaste väckningen.
- Efter **2 min** utan rullning går GPS över till sparläge: noggrannhet **100 m** och ett nytt prov först efter
  **50 m** förflyttning, så att telefonen mest använder mobilnät och wifi.
- I sparläget väcks full GPS när ett prov ligger mer än **100 m** från sparlägets första prov, eller när turen rullar.
  Var det ett falskt larm går den tillbaka till sparläget efter 2 min.
- Efter **60 min** utan rullning stängs GPS av helt, tills appen öppnas.
- Stängs appen i appväxlaren stängs GPS av direkt, tills appen öppnas igen (iOS meddelar att appen avslutas
  medan den kör i bakgrunden).
Kontrollen görs vid varje prov och en gång i sekunden. Status: antaganden. 100 m ligger över hur mycket en position
från wifi brukar hoppa; i gengäld kan början efter ett stopp, upp till ett par hundra meter, bli en prickad bit (M9).
