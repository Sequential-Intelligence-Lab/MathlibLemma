import Mathlib

/-- The Minkowski bound for the unit ideal depends only on the degree and discriminant. -/
lemma minkowskiBound_one_eq
    (K : Type*) [Field K] [NumberField K] :
    NumberField.minkowskiBound K (1 : (FractionalIdeal (𝓞 K)⁰ K)ˣ)
      = Real.sqrt (|NumberField.discr K|)
        * ((2 : ℝ) ^ FiniteDimensional.finrank ℚ K) := by
  sorry
