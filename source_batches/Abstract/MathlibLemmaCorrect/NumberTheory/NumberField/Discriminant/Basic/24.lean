import Mathlib

/-- The Minkowski bound is positive. -/
lemma minkowskiBound_pos
    (K : Type*) [Field K] [NumberField K]
    (I : (FractionalIdeal (𝓞 K)⁰ K)ˣ) :
    0 < NumberField.minkowskiBound K I := by
  sorry
