import Mathlib

/-- A dominated convergence lemma for `b → 0+` in `∫ x>0, x^q e^{-b x^p}`. -/
lemma Real.tendsto_integral_rpow_exp_neg_mul_rpow_atZero_b
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    Filter.Tendsto
      (fun b : ℝ =>
        ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-b * x ^ p))
      (Filter.nhdsWithin 0 (Set.Ioi 0))
      (Filter.pure (∫ x in Set.Ioi (0 : ℝ), x ^ q)) := by
  sorry
