import Mathlib

lemma integral_comp_sin (a b : ℝ) (f : ℝ → ℝ)
    (hf : IntervalIntegrable (fun x => f (Real.sin x)) volume a b) :
    IntervalIntegrable f volume (-1) 1 := by
  sorry
