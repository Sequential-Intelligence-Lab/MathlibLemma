import Mathlib

/-- If the discriminant of a quadratic field is positive, it is congruent to `1` modulo `4`. -/
lemma discr_quadratic_pos_congr_one_mod_four
    (K : Type*) [Field K] [NumberField K]
    (hdeg : FiniteDimensional.finrank ℚ K = 2)
    (hpos : 0 < NumberField.discr K) :
    NumberField.discr K ≡ 1 [ZMOD 4] := by
  sorry
