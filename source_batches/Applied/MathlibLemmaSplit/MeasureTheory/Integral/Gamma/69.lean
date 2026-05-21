import Mathlib

/-- A real-analytic dependence of `Γ((q+1)/p)` on `p` for `p>0`. -/
lemma Real.realAnalytic_Gamma_fraction_in_p
    (q : ℝ) :
    RealAnalyticOn ℝ (fun p : ℝ => Real.Gamma ((q + 1) / p)) (Set.Ioi 0) := by
  sorry
