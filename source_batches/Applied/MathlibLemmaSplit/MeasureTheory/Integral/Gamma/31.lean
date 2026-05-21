import Mathlib

/-- L² integrability of `x^q * exp(-b * x^p)` on `(0,∞)` when `q` is sufficiently small. -/
lemma Real.memLp_rpow_mul_exp_neg_mul_rpow_two
    {p q b : ℝ} (hp : 0 < p) (hb : 0 < b) (hq : -1 < 2 * q) :
    Memℒp (fun x : ℝ => x ^ q * Real.exp (-b * x ^ p))
      2 (Measure.restrict Measure.real (Set.Ioi 0)) := by
  sorry
