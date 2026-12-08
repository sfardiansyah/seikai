# Flashcard

A Japanese vocabulary trainer for Indonesian speakers. Each word is reviewed as multiple-choice questions in six directions, and the choice itself grades the card.

## Language

**Entry**:
A vocabulary item the user inserts — one Japanese word with its reading and a gloss.
_Avoid_: Note, vocab, word (when referring to the inserted item)

**Deck**:
A set of Entries the user studies together.
_Avoid_: Collection, folder, list

**Card**:
One review direction over an Entry, pairing a prompt Face with an answer Face. An Entry with a Reading has six Cards; one without a Reading has two.
_Avoid_: Question, item, note

**Card Direction**:
The prompt Face and answer Face of a Card before it is stored and given an id.
_Avoid_: Pair, option, Card

**Entry With Cards**:
An Entry together with the Cards stored for it, as the deck lists them.
_Avoid_: Entry detail, row

**Face**:
One of the three things known about an Entry: its kanji spelling, its Reading, or its Gloss.
_Avoid_: Field, side

**Prompt Face**:
The Face shown as the question.
_Avoid_: Front, cue

**Answer Face**:
The Face the user must select from the options.
_Avoid_: Back, target, answer

**Decoy**:
A wrong option on a Card; never a valid alternative answer to its prompt.
_Avoid_: Distractor, wrong answer, foil

**Decoy Set**:
The three Decoys stored for one Answer Face. Every Card with that Answer Face shares the set.
_Avoid_: Options, choices

**Gloss**:
An Entry's meaning, written in the Entry's Gloss Language.
_Avoid_: Definition, translation

**Entry Check**:
An advisory check of an Entry's kanji, Reading and Gloss against the Dictionary Pack and the on-device Model. It never blocks saving.
_Avoid_: Validation, lint

**Reading**:
The kana spelling of an Entry.
_Avoid_: Pronunciation, furigana (when referring to the value itself)

**Furigana**:
Kana shown above kanji to display the Reading.
_Avoid_: Ruby, annotation

**Romaji**:
The Reading in Latin letters. Derived for display, never stored or studied.
_Avoid_: Transliteration

**Grade**:
The outcome of a Review: again, hard, good, or easy.
_Avoid_: Rating, score, ease, quality

**Review**:
One presentation of a Card in a Review Session, ending in a Grade.
_Avoid_: Attempt, rep, answer

**Review Session**:
One sitting in which due Cards are shown until the queue empties.
_Avoid_: Study session, run, batch

**Candidate Pool**:
The fixed set of dictionary words from which Decoys are drawn.
_Avoid_: Pool, corpus

**Dictionary Word**:
A candidate word in the Dictionary Pack: its spelling, Reading, part of speech, and JLPT Level.
_Avoid_: JMdict entry, lookup result

**Dictionary Pack**:
The offline SQLite reduction of JMdict shipped with the app. The core pack covers N5–N4; the full pack downloads later.
_Avoid_: Database, dictionary DB

**JLPT Level**:
The N5–N1 band a Dictionary Word is assigned to.
_Avoid_: Difficulty

**Gloss Language**:
The language an Entry's Gloss and gloss Decoys are written in. One per Entry; a Card's options always share it.
_Avoid_: Locale (that is the UI language), translation

**Reviewable Entry**:
An Entry whose every existing Answer Face has a Decoy Set. Only the Cards of a Reviewable Entry enter a Review Session.
_Avoid_: Ready, complete

**Model Pack**:
The downloaded on-device model weights and tokenizer used for Entry Checks and Decoy generation.
_Avoid_: AI, LLM (when referring to the shipped asset)

**Fallback Decoys**:
Dictionary-based or deterministic Decoys used when the Model Pack is unavailable or cannot produce a valid Decoy Set.
_Avoid_: Temporary decoys, offline decoys
