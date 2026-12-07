# Japanese Vocabulary Flashcards (v1)

> Published as issue #1. The issue is canonical; this file is a local draft.

## Problem Statement

An Indonesian learner of Japanese builds their own vocabulary decks, but plain flashcards ask for free recall and then require self-grading, which is unreliable and slow. Grading by hand also means the user decides their own difficulty, so the schedule inherits their optimism. Meanwhile, multiple-choice vocabulary apps usually ship fixed option sets that are either too easy or ambiguous, and the large Japanese–Indonesian dictionaries are online or proprietary.

## Solution

An offline-first Flutter app where the user inserts their own Japanese words, and each word becomes six multiple-choice Cards (three Faces in both directions). Every Card shows the correct answer plus three Decoys generated once at insert — Decoys come from a bundled dictionary and a small on-device Japanese embedding model, so no network is needed to review. Choosing an option is the grading act: correct and fast is "easy", correct and slow is "hard", wrong is "again" and the Card returns later in the session. Glosses are Indonesian, prefilled from a reviewed Indonesian gloss pack and editable by the user.

## User Stories

1. As a learner, I want to insert a Japanese word into a deck, so that it becomes part of my study material.
2. As a learner, I want the app to look up the word in a dictionary as I type, so that I do not have to type the reading myself.
3. As a learner, I want the reading suggested from the dictionary but editable, so that unusual or missing words still work.
4. As a learner, I want an Indonesian gloss prefilled from the gloss pack but editable, so that entries matching my textbook are possible.
5. As a learner, I want to add a word the dictionary does not contain, so that slang, names, and personal vocabulary are not rejected.
6. As a learner, I want the four Cards that need a reading disabled for a word without one, so that I cannot create an unanswerable Card.
7. As a learner, I want every entry to produce all six Cards, so that I practise both recognition and production directions.
8. As a learner, I want each Card to show one correct option and three plausible Decoys, so that guessing is costly.
9. As a learner, I want Decoys to stay the same across reviews, so that "hard" and "easy" mean the same thing every time.
10. As a learner, I want a Decoy never to be a valid alternative answer, so that I am not marked wrong for a defensible choice.
11. As a learner, I want my furigana hidden when the reading is the answer, so that the card is not given away.
12. As a learner, I want my furigana hidden even in the prompt, so that kanji cards actually test reading.
13. As a learner, I want to answer by tapping one of four options, so that grading needs no self-assessment.
14. As a learner, I want my response time measured until the tap, so that hesitation is captured.
15. As a learner, I want a fast correct answer to count as "easy", a slower one as "good", and a very slow one as "hard", so that the schedule reflects fluency.
16. As a learner, I want a wrong answer revealed and counted as "again", so that I learn immediately.
17. As a learner, I want to press Next after a reveal, so that I control the pace of feedback.
18. As a learner, I want an "again" Card to reappear later in the same session, so that I fix it while it is fresh.
19. As a learner, I want to adjust the time thresholds, so that the grading fits my speed.
20. As a learner, I want to review with the network off, so that I can study anywhere.
21. As a learner, I want a small dictionary bundled with the app, so that it works the moment I install it.
22. As a learner, I want the full dictionary, gloss pack, and model downloaded in the background on first launch, so that the app binary stays small.
23. As a learner, I want downloads to survive interruptions, so that a flaky connection does not mean starting over.
24. As a learner, I want to see what is downloading and how large it is, so that I can decide when to do it.
25. As a learner, I want a session that only shows due Cards, so that I do not review what I already know.
26. As a learner, I want Indonesian UI text, so that the app matches the language I study in.
27. As a learner, I want to browse my entries and decks, so that I can see what I have added.
28. As a learner, I want to regenerate a deck's Decoys, so that I can benefit from improvements after the fact.

## Implementation Decisions

**Architecture.** Four layers. `domain` is pure Dart: Entry, Card, Face, Grade, Review, Decoy, Decoy Set, and the ports `DecoyGenerator`, `GlossSource`, `ReadingSource`, `Scheduler`, plus repository interfaces. `application` holds use cases: InsertEntry, MaterialiseCards, GenerateDecoys, BuildSession, SubmitAnswer. `infrastructure` implements the ports with SQLite, the JMdict pack, the Ruri ONNX embedder, FSRS, and the asset downloader. `presentation` is Flutter with Riverpod. Invariants live in `domain`: Decoys frozen at insert, a Decoy is never a valid answer, furigana and romaji never render on the answer Face.

**Persistence.** SQLite via `drift`. Tables: `entries` (kanji, reading, gloss, gloss_language, part_of_speech, jlpt_level, dictionary_id, created_at); `decks` and `deck_entries`; `cards` (entry, prompt_face, answer_face, FSRS state: due, stability, difficulty, reps, lapses, last_review); `decoy_sets` keyed by (entry, answer_face) and `decoys` (set, text, source); `reviews` (card, grade, response_ms, chosen_decoy, reviewed_at). Decoys are keyed by Answer Face, so six Cards share three sets.

**Dictionary assets.** JMdict (via jmdict-simplified JSON) is reduced at build time to headwords, readings, parts of speech, kanji forms, JLPT level, and a reading→words index (homophone lookup). Two packs: a bundled core pack (N5–N4, a few MB) and a downloadable full pack (~15–20 MB, glosses dropped since Glosses are Indonesian). The pack loader is a `ReadingSource` and the source of the Candidate Pool.

**Gloss pack.** A build-time script translates the Candidate Pool's glosses to Indonesian and emits a file with a `reviewed` flag per entry. Only reviewed entries are served as Decoys or prefills. Output is a JMdict derivative under CC BY-SA 4.0; attribution ships in an about screen.

**Embedding and candidate pool.** Ruri v3 30m (Apache 2.0) runs on-device through ONNX, used only to embed the user's headword at insert. The Candidate Pool's vectors are precomputed at build time and shipped (~8 MB), never computed on the phone. Prompt/passage prefixes (`クエリ: `, `文章: `) are applied as the model requires.

**Decoy generation per Answer Face.**
- Answer Face = Reading: candidates are homophones from the reading index and other readings of the same kanji; filtered by part of speech, JLPT band, and the ambiguity guard.
- Answer Face = kanji: candidates are Candidate Pool words nearest the headword in embedding space, with a different spelling; filtered identically.
- Answer Face = Gloss: candidates are the Glosses of those same nearest words; rejected if a character n-gram overlap test says the Gloss is too close to the correct one.
Three Decoys per set, positions shuffled per Review, no model call after insert.

**Grading.** A Review is graded from (correct, response_ms). Defaults: easy under 3 s, good under 7 s, hard under 12 s, otherwise again. Thresholds are per Answer Face (production directions get more time) and user-adjustable. Wrong always grades again regardless of time. A wrong answer reveals the correct option, blocks further taps, and shows Next; the Card is requeued later in the same session.

**Scheduling.** FSRS with default weights. "Again" uses a short in-session learning step. Raw response time and chosen Decoy are logged with every Review.

**Offline assets.** Bundled core dictionary so the app is usable before any download. First-launch downloader for the full pack, gloss pack, pooled vectors, and model, with progress, cancel, and resume. Downloads are verified by checksum before use.

**Localisation.** Indonesian strings with English fallback, externalised from the start.

## Testing Decisions

Good tests describe externally observable behaviour, not internals. The seams, highest first:

1. **Domain (pure, no I/O).** Grading from (correct, ms, thresholds); the ambiguity guard; card materialisation (six Cards from three Faces); the "never render furigana on the answer Face" rule. Fast, no Flutter, no database.
2. **Application use cases with fake ports.** InsertEntry → MaterialiseCards → GenerateDecoys as one flow against an in-memory dictionary and gloss source; BuildSession respects due dates and requeues "again"; SubmitAnswer writes a Review and updates card state. This is the single seam most v1 behaviour is proven through.
3. **Infrastructure integration (narrow).** The JMdict→SQLite build script against a small fixture; the drift repositories against an in-memory database; the downloader's resume logic against a local file server. The ONNX embedder gets one smoke test that the model loads and produces a 768-dim vector, not a quality test.

Prior art: none, this is greenfield.

## Out of Scope

Sync and accounts; bulk import from CSV or Anki; single-kanji entries; FSRS per-user weight optimisation; statistics and charts; audio and TTS; handwriting input; shared decks; an in-app dictionary browser beyond lookup at insert; on-device text generation.

## Further Notes

Flutter is not installed on the development machine, so SDK setup is the first build step.

The smallest credible risk to prove first is the Ruri tokenizer running on-device and the pooled vectors scoring sensibly for a sample of words; if that fails, the gloss Decoy strategy needs rethinking while the rest of the app stands.

Response-time grading is a deliberate product bet: it removes self-grading but makes the thresholds load-bearing, so raw milliseconds are stored and thresholds are configurable from day one.
