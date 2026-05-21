import Mathlib

/-- A dominated convergence lemma for `b → ∞` in `∫ x>0, x^q e^{-b x^p}`. -/
lemma Real.tendsto_integral_rpow_exp_neg_mul_rpow_atTop_b
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    Filter.Tendsto
      (fun b : ℝ =>
        ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-b * x ^ p))
      Filter.atTop
      (Filter.pure 0) := by
  sorry
