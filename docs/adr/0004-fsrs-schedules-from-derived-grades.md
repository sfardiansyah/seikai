# FSRS schedules from grades derived from correctness and response time

**Status**: accepted

Cards are scheduled with FSRS using its default weights and per-card state in the local database. The four FSRS ratings are not chosen by the user; they are derived from whether the choice was correct and how long it took — a correct choice is "easy", "good", or "hard" by response time, anything slower than the hard threshold is "again", and a wrong one is "again" with an in-session requeue. Raw response time is stored with every Review so thresholds can be retuned without rewriting history.

Alternative: SM-2, rejected because it has no natural four-grade model and because FSRS is what Anki itself moved to. Per-user weight optimisation is deferred; it needs a review history the app will not have at launch.
