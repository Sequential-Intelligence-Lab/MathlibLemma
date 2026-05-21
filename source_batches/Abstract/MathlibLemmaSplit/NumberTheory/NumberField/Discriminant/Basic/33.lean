import Mathlib

/-- A lemma about the interaction between discriminant and tensor product of number fields. -/
lemma discr_tensor_eq
    (K L : Type*) [Field K] [Field L]
    [NumberField K] [NumberField L]
    [Algebra ℚ K] [Algebra ℚ L] :
    (NumberField.discr (K ⊗[ℚ] L)) =
      (NumberField.discr K) ^ (FiniteDimensional.finrank ℚ L) *
      (NumberField.discr L) ^ (FiniteDimensional.finrank ℚ K) := by
  sorry
