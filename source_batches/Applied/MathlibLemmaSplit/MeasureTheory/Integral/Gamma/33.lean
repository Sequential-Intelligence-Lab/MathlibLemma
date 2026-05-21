import Mathlib

/-- An asymptotic equivalence at `+∞` for the Gamma kernel and a pure exponential. -/
lemma Real.isEquivalent_atTop_exp_neg_rpow
    {p : ℝ} (hp : 0 < p) :
    (fun x : ℝ => Real.exp (-(x ^ p))) ~[Filter.atTop]
      (fun x => Real.exp (-x ^ (p / 2))) := by
  sorry
