import Mathlib

/-- L¹ integrability of `x^q * exp(-b * x^p)` on `(0,∞)` with respect to Lebesgue measure. -/
lemma Real.memLp_rpow_mul_exp_neg_mul_rpow_one
    {p q b : ℝ} (hp : 0 < p) (hq : -1 < q) (hb : 0 < b) :
    Memℒp (fun x : ℝ => x ^ q * Real.exp (-b * x ^ p))
      1 (Measure.restrict Measure.real (Set.Ioi 0)) := by
  sorry
