# Similarity is computed on Japanese headwords, not on gloss text

**Status**: superseded by ADR-0005 (cloud LLM decoys with local fallback); kept for the deferred on-device track

Choosing a gloss Decoy means finding "a word this learner could confuse with the target". We compare the Japanese headwords with a Japanese-only sentence encoder (Ruri v3 30m, Apache 2.0, ~40 MB int8) rather than comparing Gloss text with a multilingual model. Retrieval is lexical, and the Gloss Language only decides which text is displayed.

This keeps the model small, keeps one tokenizer instead of two, and means that moving from English to Indonesian Glosses changes the Gloss source alone — the retrieval layer is untouched.

Alternatives considered: a multilingual encoder over Gloss text (~120 MB, harder tokenizer). Rejected: it adds a second language layer to a problem that is fundamentally about Japanese word relationships, and it would have to be swapped again for every new Gloss Language.
