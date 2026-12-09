# Endringer fra Claude-chatter (nyeste øverst)

## 2026-12-09 – reklamesjekk (studio-kit 1.4.7)
- studio-kit 1.4.7 installert (`Studio.ads.busy`, live-oppdatering laster aldri på nytt bak en reklame).
- Gjenoppliving med video: «Revived!»-banner og gjenoppliving bare når videoen ble sett ferdig. Pauseskjermen kan ikke åpne seg på grunn av videoen (`adOn` i `visibilitychange` og `Studio.hooks.pause`). Hvis videoen ikke blir sett ferdig, slutter runden og et kort sier «No revive».
- Doble chips: et tydelig kort viser «Chips doubled! +X» og ny saldo. Før kom bare et banner som lå bak oppsummeringsskjermen. Hvis videoen ikke blir sett ferdig, sier et kort at ingenting ble lagt til, og knappen kommer tilbake. Belønningen gis én gang og er lik beløpet på knappen.
- `Studio.goodMoment` etter en seier kjøres bare på sluttskjermen (`state === 'end'`) og ikke rett etter en video. Før var vilkåret bare `state !== 'play'`.
- Ny `Studio.hooks.audioReset` → `Snd.reset()`. Lyden bygges på nytt etter en fullskjermsreklame (iPhone kan ellers bli stum) og starter igjen ved neste trykk. Før hadde spillet ingen audioReset-hook.
- Spillet har ikke et eget versjonsnummer, bare appversjonen i `studio.config.json`, som ikke skal røres. Derfor er ingen versjon økt.
- Testet med Playwright (iPhone 14, falsk video som skjuler siden): gjenoppliving og doble chips med fullført og avbrutt video, ingen pause, ingen dobbel belønning, `goodMoment` én gang etter seier uten video og aldri etter tap. Lyd-reset er også testet. Spillet har ingen egne testskript.
