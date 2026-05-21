import Mathlib

/-- If the discriminant of a quadratic field is negative, it is congruent to `0` or `1` modulo `4`. -/
lemma discr_quadratic_neg_congr_zero_or_one_mod_four
    (K : Type*) [Field K] [NumberField K]
    (hdeg : FiniteDimensional.finrank ℚ K = 2)
    (hneg : NumberField.discr K < 0) :
    NumberField.discr K ≡ 0 [ZMOD 4] ∨ NumberField.discr K ≡ 1 [ZMOD 4] := by
  sorry
