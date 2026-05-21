import Mathlib

lemma Real.eq_iff_cauchy_eq (x y : ℝ) : x = y ↔ x.cauchy = y.cauchy := by
  constructor
  · intro h
    simpa [h]
  · intro h
    cases x
    cases y
    cases h
    rfl
