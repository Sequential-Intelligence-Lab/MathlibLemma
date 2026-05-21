import Mathlib

/-- A relation between an integral on `ℝ` and its truncations for Gamma-type kernels. -/
lemma Real.integral_truncate_tendsto_rpow_mul_exp_neg_abs_rpow
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    Filter.Tendsto
      (fun R : ℝ => ∫ x in Set.Icc (-R) R, |x| ^ q * Real.exp (-(|x|) ^ p))
      Filter.atTop
      (Filter.atTop.map (fun y => y)) := by
  sorry
