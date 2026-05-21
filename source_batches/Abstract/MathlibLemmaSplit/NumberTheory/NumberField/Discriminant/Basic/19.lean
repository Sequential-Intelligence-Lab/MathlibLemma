import Mathlib

/-- A lower bound on the Minkowski bound in terms of the absolute norm of an ideal. -/
lemma absNorm_le_minkowskiBound
    (K : Type*) [Field K] [NumberField K]
    (I : (FractionalIdeal (𝓞 K)⁰ K)ˣ) :
    (FractionalIdeal.absNorm (I : FractionalIdeal (𝓞 K)⁰ K) : ℝ)
      ≤ NumberField.minkowskiBound K I := by
  sorry
