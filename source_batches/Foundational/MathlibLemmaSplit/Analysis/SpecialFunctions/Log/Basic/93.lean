import Mathlib

lemma Real.log_le_log_of_le_one {x y : ℝ}
    (hx : 0 < x) (hy : 0 < y) (hy1 : y ≤ 1) (hxy : x ≤ y) :
    Real.log y ≤ Real.log x := by
  sorry
