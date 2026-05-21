import Mathlib

/-- Monotonicity of the Minkowski bound with respect to inclusion of fractional ideals. -/
lemma minkowskiBound_mono_ideal
    (K : Type*) [Field K] [NumberField K]
    {I J : (FractionalIdeal (𝓞 K)⁰ K)ˣ}
    (hIJ : (I : FractionalIdeal (𝓞 K)⁰ K) ≤ (J : FractionalIdeal (𝓞 K)⁰ K)) :
    NumberField.minkowskiBound K I ≤ NumberField.minkowskiBound K J := by
  sorry
