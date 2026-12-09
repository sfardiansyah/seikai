# A Deck's Gloss Language is fixed at creation

**Status**: accepted 2026-12-09

A Deck has one Gloss Language (`decks.meaning_lang`), chosen when the Deck is created. Its Entries' Glosses and Gloss Decoys are written in that language. The language cannot be changed afterwards. The app starts with no Decks and no Cards; the user creates a Deck by naming it and choosing its language.

To study the same words in another language, the user creates another Deck. The app does not translate, re-enrich or copy Entries between Decks.

## Why

One language per Deck keeps the generation prompt, the Decoy candidate pool and the review options consistent. Making the language immutable removes a destructive migration path: there is no way to wipe a Deck by changing a setting, and no ambiguous "regenerate meanings" behaviour. Re-enriching on change was rejected because it silently rewrites user-owned Glosses; deleting on change was rejected because it is data loss behind an ordinary setting.

## Consequences

- `decks.meaning_lang` is the only source of truth; `entries.gloss_language` is removed.
- `glossLanguage` on the Entry model becomes a read-through of its Deck.
- Deck settings show the language read-only, with the reason.
- The Deck list and creation screen are v1, because there is no implicit Deck.
- Adding a language later means a new Deck, not a migration.
