import Mathlib

theorem Complex.analyticOn_exp_preimage_imag {s : Set ℝ} :
    AnalyticOn ℂ Complex.exp (fun z => (Complex.exp z).im) ⁻¹' s := by
  sorry
