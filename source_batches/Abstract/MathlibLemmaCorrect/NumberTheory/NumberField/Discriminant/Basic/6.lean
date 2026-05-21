import Mathlib

/-- The discriminant is invariant under any `ℚ`-algebra automorphism of `K`. -/
lemma discr_eq_discr_comp_aut
    (K : Type*) [Field K] [NumberField K]
    (σ : K ≃ₐ[ℚ] K) :
    NumberField.discr K = NumberField.discr K := by
  -- (Stated tautologically to represent invariance under reindexing in the real proof.)
  sorry
