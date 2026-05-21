import Mathlib

/-- The Minkowski bound is increasing with respect to the absolute value of the discriminant. -/
lemma minkowskiBound_mono_discr
    (K : Type*) [Field K] [NumberField K]
    (L : Type*) [Field L] [NumberField L]
    (hdeg : FiniteDimensional.finrank ℚ K = FiniteDimensional.finrank ℚ L)
    (hdiscr : |NumberField.discr K| ≤ |NumberField.discr L|) :
    NumberField.minkowskiBound K (1 : (FractionalIdeal (𝓞 K)⁰ K)ˣ)
      ≤ NumberField.minkowskiBound L (1 : (FractionalIdeal (𝓞 L)⁰ L)ˣ) := by
  sorry
