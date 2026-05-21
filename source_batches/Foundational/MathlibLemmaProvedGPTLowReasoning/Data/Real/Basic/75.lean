import Mathlib

lemma Real.nonneg_of_sq_eq_self {x : ℝ} (h : x ^ 2 = x) : 0 ≤ x := by
  by_contra hx
  have hxlt : x < 0 := lt_of_not_ge hx
  have hsq_nonneg : 0 ≤ x ^ 2 := sq_nonneg x
  have hxltx2 : x < x ^ 2 := lt_of_lt_of_le hxlt hsq_nonneg
  have : x < x := by simpa [h] using hxltx2
  exact lt_irrefl _ this