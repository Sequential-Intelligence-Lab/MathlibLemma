import Mathlib

lemma integrableOn_Ioi_rpow_mul_exp_neg_sq
    {s : ℝ} :
    IntegrableOn (fun x : ℝ => x ^ s * Real.exp (-x^2)) (Ioi 0) := by
  sorry
