import Mathlib

lemma integral_comp_cos (a b : ℝ) (f : ℝ → ℝ)
    (hf : IntervalIntegrable (fun x => f (Real.cos x)) volume a b) :
    IntervalIntegrable f volume (-1) 1 := by
  sorry
