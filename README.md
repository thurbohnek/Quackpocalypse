# Quackpocalypse

© 2026 Ørjan Grane / Studio.grane. All rights reserved.

A rubber-duck arena survivor roguelite: the grime apocalypse has arrived, and one brave rubber duck stands in its way. Swim around, let your weapons fire automatically, pop waves of grime, collect pearls, level up and evolve your weapons. Survive 12 minutes and defeat the Loofah King.

## Play

Play it at **https://thurbohnek.github.io/Quackpocalypse/** or open `index.html` in any modern browser. Everything (graphics, sound, music) is in this single file — no build step, no dependencies.

## Controls

- **Touch:** choose in Settings between Floating stick, Fixed stick, Arrow buttons, Tap to swim, Swipe and Tilt (fixed stick and arrows can be placed left, middle or right in three sizes)
- **Keyboard:** WASD or arrow keys to move, Esc/P to pause, 1/2/3 to pick level-up cards, R to reroll

## Features

- Rewards for skill: damage-driven boss meter (deal damage and bosses come sooner; ignore them and they stack up), speed bonus, bronze/silver/gold medals per stage, Speedy and No-hit boss bonuses, Untouchable runs and an XP combo
- Stats screen with a bestiary of every enemy and boss you have popped

- 10 stages, each with its own hazard, new enemies and final boss: The Bathtub, Kitchen Sink, Swimming Pool, Laundry Room, Garden Pond, Hot Spring, Tide Pool, Frozen Lake, The Sewer and the Grime Factory finale

- 16 weapons, each with 5 levels and an evolution (8 unlocked by clearing stages, see the Armory)
- 13 passive items
- 40 bosses (4 per stage) and dozens of enemy types
- 9 unlockable ducks with their own starting weapon and traits
- Permanent upgrades bought with rubber chips
- Water Temperature difficulty levels after your first win

## Copyright

Copyright © 2026 Ørjan Grane / Studio.grane. All rights reserved.

This is **not** open-source software. The code, graphics, sounds and music may not be copied, modified, redistributed, re-hosted or used commercially without written permission. See [LICENSE](LICENSE) for the full terms.

Fonts (Luckiest Guy and Nunito) are loaded from Google Fonts and remain under their own open licenses.

Contact: studio.grane@gmail.com

## Studio kit (Studio.grane intro)
The Studio.grane logo intro (the same as in Stable Stack) comes from the shared studio kit (`studio-kit/`, a copy of
`thurbohnek/studio-kit`). `node studio-kit/build/studio-build.mjs` puts the kit into `index.html` itself, between
`<!--studio-kit:start-->` and `<!--studio-kit:end-->` (settings: `studio.config.json`, so far only `"modules": ["intro"]`).
Don't edit between the markers; run the build again after changing `index.html` (it replaces the old kit part, never adds a
second one). The app's launch screen is #0E1330, the intro's background. The intro does not show in automated browsers
(Playwright); `?intro=1` forces it, `?nointro` skips it.
