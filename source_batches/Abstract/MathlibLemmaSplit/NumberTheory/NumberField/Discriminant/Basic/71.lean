import Mathlib

/-- A lemma stating that if a number field is Galois over `ℚ`, its discriminant is
a perfect square up to sign. -/
lemma discr_galois_is_square_up_to_sign
    (K : Type*) [Field K] [NumberField K]
    [IsGalois ℚ K] :
    ∃ m : ℤ, NumberField.discr K = m ^ 2 ∨ NumberField.discr K = - m ^ 2 := by
  sorry
