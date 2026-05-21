import Mathlib

/-- Integrability of a Gamma-type kernel near `0`. -/
lemma Real.integrable_rpow_exp_neg_rpow_atZero
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    IntegrableAtFilter (fun x : ℝ => x ^ q * Real.exp (-(x ^ p))) (Filter.nhdsWithin 0 (Set.Ioi 0)) := by
  sorry
