import Mathlib

/-- For a fixed number field `K`, only finitely many fractional ideals have Minkowski bound
bounded by a given constant. -/
lemma finite_ideals_of_minkowskiBound_le
    (K : Type*) [Field K] [NumberField K] (B : ℝ) :
    {I : (FractionalIdeal (𝓞 K)⁰ K)ˣ //
      NumberField.minkowskiBound K I ≤ B}.Finite := by
  sorry
