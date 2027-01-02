# Endringer fra Claude-chatter (nyeste øverst)

## 2.1.2027 – «Chat with Studio.grane», og svaret kommer midt i spillet, studio-kit 1.4.20 (felles chat, bare main/beta – IKKE live)
- «Send feedback» heter nå «Chat with Studio.grane» og ligger øverst i Settings (Ørjans ønske).
- Et svar kommer som kort midt på skjermen også mens man spiller, og spillet står stille bak (`hooks.canShowReply`, `hooks.replyHold`/`pause`). Spillet spør hvert minutt det første døgnet etter en melding, ellers hvert tiende.

## 2.1.2027 – Send feedback er en chat, studio-kit 1.4.19 (felles chat, bare main/beta – IKKE live)
- Spillerens meldinger til høyre, våre svar til venstre, skrivefeltet nederst. Erstatter knappen «Replies from Studio.grane» fra 1.4.18. Boksen blir stående etter Send, og lukkes med ✕.
- De 30 siste meldingene ligger på telefonen. Et svar som kommer mens boksen er åpen, legger seg rett i chatten.

## 2.1.2027 – svarene kan leses igjen, studio-kit 1.4.18 (felles chat, bare main/beta – IKKE live)
- De 10 siste svarene ligger på telefonen. Kortet sier «You can read this again under Send feedback», og meldingsboksen har knappen «Replies from Studio.grane» når det finnes svar.
- Databasen for svar er lagt inn 2.1, og et ekte svar er sett på Ørjans telefon (Crusher beta).

## 2.1.2027 – svar til spillere, studio-kit 1.4.17 (felles chat, bare main/beta – IKKE live)
- «Send feedback» sender med en tilfeldig kode som også ligger på telefonen. Studio.grane kan svare på den, og spilleren ser svaret én gang i spillet («Reply from Studio.grane», OK / Write back). Ny modul `replies` i `studio.config.json`.
- Kortet kommer bare på menyene, aldri i en runde.
- Personvernsiden har fått et punkt om koden. Testet i nettleser med etterlignet server på 360×640: sendt, vist, lukket, ikke vist igjen.
- **Må ikke til `live` før databasedelen er lagt inn** (`studio-kit/supabase/migrations/2027-01-02-replies.sql`) og Ørjan har prøvd på beta.

## 30.12.2026 – nettsiden: Google Play-knapp (felles chat, live `2eb8142` + main)
- `android.playLive` er nå true i `studio.config.json`: siden på studio.grane.app lenker til Google Play i stedet for «Android: coming soon». Ingenting endres i selve spillet eller appene.

## 28.12.2026 – vibrasjon virker også i dagens Android-app (felles chat, bare main/beta – IKKE live)
- `vib()` bruker `navigator.vibrate` på Android (appen og Chrome) når Haptics-tillegget mangler, så det trengs ikke nytt app-bygg. iPhone er uendret. Bryteren vises der telefonen kan vibrere (`canVib`).
- Ørjan kjente ingen vibrasjon i Chrome på Android 28.12 kl. 09.36 (pulser på 15–30 ms). Pulsene er nå 40–250 ms, og bryteren gir 300 ms når den slås på. Årsaken er ikke bekreftet.
- Testet i Playwright med etterlignet app, ikke bekreftet på ekte telefon.

## 2026-12-22 – vibrasjon (main/beta, IKKE live)
- Bruker `Studio.haptic` (studio-kit 1.4.13): lite treff `light`, stort treff (15 % av livet eller mer) `medium`, nytt nivå `success`, bossdød `heavy`, når anda dør `error`. Treff vibrerer høyst én gang per 0,3 s.
- Ny bryter «Vibration» i Settings og pause (`SAVE.settings.vib`, på som standard, også for gamle lagringer). Bryteren vises bare når `Studio.canHaptic()` er sann.
- Testet i Playwright med etterlignet Haptics-plugin og uten plugin, ingen feil. Ikke testet på ekte telefon: trenger iPhone-app 1.0.8 eller neste Android-versjon.
## 28.12.2026 – studio-kit 1.4.15: reklamen venter til den er lukket (felles chat, live + main)
- Reklamemodulen svarer når en fullskjermsreklame ÅPNER og når bonusen er tjent, så spill og lyd gikk videre bak reklamen. Kitet venter nå til den er lukket. Lukkes en video for tidlig, sier spillet det.
- Bare studio-kit er endret. Prøvd med etterlignet reklame, ikke på telefon.

## 2026-12-22 – nybegynnerhjelpen (GIFT_TO) lagt ut på live, kit 1.4.13, app 1.0.8 (felles chat)
- Ørjan sa ja 22.12. Siden er bygget på nytt med studio-kit 1.4.13. Spillkoden er ikke endret.
- Nytt i kitet: `Studio.haptic('light'|'medium'|'heavy'|'success'|'warning'|'error')` og `Studio.canHaptic()`. Virker på iPhone fra app 1.0.8, gjør ingenting ellers.
- `quack_chips2x` var aldri sendt til Apple. Sendes med iPhone-versjon 1.0.8.
- Supabase: høyst 300 hendelser per spiller per time (resten forkastes stille), testtelefoner er filtrert bort i `studio_daily` og `studio_player_days`.
- Testet i nettleser: starter og kan spilles uten feil.

## 2026-12-21 – brett 2-spranget, tapsskjerm, zoom på telefon, menyer (main/beta, IKKE live)
- Nybegynnerhjelpen er nå en mengde (`run.rookie` 0–1, tabellen `HELP`) som fases ut over brett 1–3, i stedet for å forsvinne helt etter første seier. Aldri hjelp på varmere vann.
- Simulert med en enkel bot, 14 runder per brett, median overlevelse før → nå: brett 1 første gang 226 → 226 s, brett 1 etter seier 95 → 158 s, brett 2 74 → 149 s, brett 3 104 → 119 s, brett 4 105 → 105 s.
- Sluttskjermen: ny boks «N more chips to …» / «You can afford an upgrade!» med Upgrades-knapp. Back i butikken går tilbake til sluttskjermen.
- Første tap fyller opp til 40 chips (`GIFT_TO`), én gang, bare hvis ingenting er kjøpt (`SAVE.seen.gift`).
- Telefon: kameraet er 30 % nærmere (mindre på små nettbrett, uendret fra 700 px bredde). Fiendene dukker opp på samme avstand som før (`cam.far`).
- Perler er mintgrønne i stedet for hvite, så de ikke ligner på såpefiendene.
- Resume øverst i pausemenyen, egen bakgrunn på bunnfeltet i «Pick a Duck», mindre hintbobler.
- Testet i Playwright med ekte trykk (320–844 px bredde + nettbrett), ingen feil. Ikke testet på ekte telefon.
- Til felles chat: `studio_events` har ingen grense på antall innsendinger, og robotøkter (Play/App Store-testere) bør filtreres. Vibrasjon krever native plugin.

## 2026-12-14 (2) – kjøpet tilbys på et godt øyeblikk (studio-kit 1.4.12, felles chat)
- Ørjan: kjøpet («dobbel for alltid») lå bare i innstillingene. Nå tilbys det rolig i `Studio.goodMoment` via `hooks.offer`: et kort nederst med tittel, tekst, pris og «No thanks».
- Kitets regler:
  - spilleren er hektet: 20 min spilt totalt og 2. økt eller senere
  - ikke de første 2 min av en økt
  - aldri etter tap og aldri mens man spiller
  - høyst én gang per døgn og 5 ganger totalt
  - bare når butikken har en pris
  - vises i stedet for en mellomreklame i det øyeblikket
- Eier man kjøpet allerede, vises ingenting. Hendelsen `offer` logges i statistikken.
- Røyktestet i alle fire spill, og tilbudet ble vist med riktig tekst og pris. Det kommer ikke etter tap og ikke to ganger samme dag.

## 2026-12-14 – studio-kit 1.4.11 (felles chat)
Rettinger fra Crusher-chattens QA-liste:
- **Tilbakeknappen:** `Studio.kitBack()` lukker kitets egne vinduer (feedback, «your stats», gjenopprettingskode og oppdateringsstriper). Statistikkspørsmålet blir stående til spilleren har svart.
- **Skylagring:** `kit.noads` står i `KIT_KEYS`, så en gjenopprettingskode kopierer aldri «ingen reklame» videre.
- **Uten nett ved oppstart:** reklame og butikk starter også fra bryteren som er lagret på telefonen.
- **Belønningsvideo:** lastingen gir opp etter 15 s, med melding, og visningen etter 120 s.
- **Gjenopprett kjøp:** `iap.restore()` gir `{ok, found}` og sier «No purchases to restore» når det ikke er noe å hente.
- **Kjøpssperren** på 10 s gjelder bare etter et ekte kjøp, ikke etter et avbrutt kjøp.
- **Kitets egen toast** ligger øverst, ikke over spillknappene.
- `app/native/app-shell.js`: tilbakeknappen bruker `Studio.kitBack()`. Dette er en del av den native appen og gjelder først fra neste butikkversjon. Til da lukker den gamle koden fortsatt feedback-vinduet.
- Bygget på nytt og røyktestet: kit 1.4.11, ingen feil i konsollen, og feedback-vinduet lukkes med `kitBack`.

## 2026-12-11 – lettere start sluppet til live
- `live` flyttet til 02ae194 (STAGE_EASE fra 9.12). Røyktestet igjen i Playwright (390×844): PLAY starter runden, 40 s uten feil.
- Hvorfor: alle 53 runder i statistikken er på brett 1–2, og nesten ingen vinner. Snittet dør etter ~50 s på nivå 2–3.

## 2026-12-09 – lettere start, like vanskelig mot slutten (bare main/beta, ikke live ennå)
- Ny `STAGE_EASE` per brett: [0.55, 0.6, 0.68, 0.76, 0.84, 0.9, 0.95, 1, 1, 1]. Erstatter det gamle «brett 1: 70 % HP».
- Vanlige fiender: HP ganges med E, og HP-veksten utover i runden er også tregere (E på veksten, og den bratte veksten etter 4 min starter (1 − E)·400 s senere). Skade ganges med 0,4 + 0,6·E.
- Bosser: HP ganges med 0,2 + 0,8·E. Det er fast per brett og følger ikke spillerens oppsett. Boss-skade følger fiendeskaden.
- Brett 8–10 er helt uendret (E = 1). Rookie-hjelpen på brett 1 er beholdt.
- Hvorfor: `run`-statistikken (46 runder) har 0 seire. Den eneste lange ekte runden (461 s, nivå 20) døde.
- Simulert med en bot som unngår fiender, skudd og varslede angrep, 3 runder per oppsett. Brett 1 uten kjøpte oppgraderinger: før 0/3 seire (død etter ~5–7 min), nå 1/3 seire og ~7–9 min. Brett 2: før død etter ~3,5–5 min, nå ~6 min. Brett 10 med fullt kjøpt: likt før og etter.
- Bygget med komprimert kit (`npm install` i studio-kit/, så studio-build). Spillet har ingen egne testskript. Røyktestet i Playwright uten feil.

## 2026-12-09 – reklamesjekk (studio-kit 1.4.7)
- studio-kit 1.4.7 installert (`Studio.ads.busy`, live-oppdatering laster aldri på nytt bak en reklame).
- Gjenoppliving med video: «Revived!»-banner og gjenoppliving bare når videoen ble sett ferdig. Pauseskjermen kan ikke åpne seg på grunn av videoen (`adOn` i `visibilitychange` og `Studio.hooks.pause`). Hvis videoen ikke blir sett ferdig, slutter runden og et kort sier «No revive».
- Doble chips: et tydelig kort viser «Chips doubled! +X» og ny saldo. Før kom bare et banner som lå bak oppsummeringsskjermen. Hvis videoen ikke blir sett ferdig, sier et kort at ingenting ble lagt til, og knappen kommer tilbake. Belønningen gis én gang og er lik beløpet på knappen.
- `Studio.goodMoment` etter en seier kjøres bare på sluttskjermen (`state === 'end'`) og ikke rett etter en video. Før var vilkåret bare `state !== 'play'`.
- Ny `Studio.hooks.audioReset` → `Snd.reset()`. Lyden bygges på nytt etter en fullskjermsreklame (iPhone kan ellers bli stum) og starter igjen ved neste trykk. Før hadde spillet ingen audioReset-hook.
- Spillet har ikke et eget versjonsnummer, bare appversjonen i `studio.config.json`, som ikke skal røres. Derfor er ingen versjon økt.
- Testet med Playwright (iPhone 14, falsk video som skjuler siden): gjenoppliving og doble chips med fullført og avbrutt video, ingen pause, ingen dobbel belønning, `goodMoment` én gang etter seier uten video og aldri etter tap. Lyd-reset er også testet. Spillet har ingen egne testskript.
