# Decoys are keyed by answer face and frozen at insert

**Status**: accepted

An Entry has up to six Cards (six when it has a Reading, two otherwise) but only three Answer Faces (kanji, Reading, Gloss), so Decoys are stored per Answer Face, not per Card: `kanji→gloss` and `reading→gloss` share one Decoy Set. Decoys are generated once, when the Entry is inserted, and never change afterwards. Grading compares the user's choice against a fixed set of options; if the options changed between Reviews, "hard" and "easy" would stop being comparable and the schedule would drift.

Each Answer Face has its own selection strategy: Reading Decoys come from homophones and other readings of the same kanji, kanji Decoys from words with a similar Gloss but a different spelling, and gloss Decoys from the semantic Candidate Pool.

Invariant: a Decoy is never also a valid answer to its prompt. The guard is a character n-gram overlap test against the correct Gloss, which works for Indonesian's affixation where word-token overlap does not.

Consequences: improving a generator later does not update Decks already built; a "regenerate Deck" action is the upgrade path, and it must be explicit because it changes the options of cards already in rotation.
