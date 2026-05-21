import Mathlib

/-- An asymptotic equivalence near `0` for the normalized Gamma kernel. -/
lemma Real.isEquivalent_near_zero_rpow_exp
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    (fun x : ℝ => x ^ q * Real.exp (-(x ^ p))) ~[𝓝[>] 0]
      (fun x => x ^ q) := by
  sorry
