# Indonesian Glosses are a build-time derivative of JMdict

**Status**: withdrawn 2026-12-09; the reviewed Indonesian Gloss pack was removed. Glosses are user-authored until the LLM slice, and JMdict remains the reference for readings and parts of speech.

No open Japanese→Indonesian gloss dataset exists: JMdict covers English plus several European languages, published JLPT datasets are English or Russian, and the large Indonesian–Japanese dictionaries (Mazii and similar) are proprietary. Indonesian Glosses are therefore produced off-device, once, by translating the Candidate Pool's JMdict English glosses, and shipped as data. A per-entry review flag gates what enters the pool; unreviewed translations are never served as Decoys or prefills.

The output is a derivative work of JMdict, so JMdict's CC BY-SA 4.0 terms apply to it: attribution and share-alike.

Consequences: gloss quality is our responsibility, and JMdict corrections do not flow into the Indonesian pack. The review pass over the most common few thousand words is the real v1 quality gate — not the code.
