import Mathlib

lemma differentiableOn_of_deriv_continuous {f : ℝ → ℝ} {s : Set ℝ}
    (hcont : ContinuousOn (fun x => deriv f x) s) :
    DifferentiableOn ℝ f s := by
  sorry
