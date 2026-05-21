import Mathlib

/-- Bounding the number of ideals of bounded norm in terms of the discriminant. -/
lemma finite_ideals_of_norm_le
    (K : Type*) [Field K] [NumberField K] (N : ℕ) :
    {I : Ideal (𝓞 K) // (Ideal.absNorm I) ≤ N}.Finite := by
  sorry
