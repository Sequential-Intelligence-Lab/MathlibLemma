import Mathlib

lemma deriv_continuous_of_differentiableOn {f : ℝ → ℝ} {s : Set ℝ}
    (hfd : DifferentiableOn ℝ f s)
    (hsopen : IsOpen s) :
    ContinuousOn (fun x => deriv f x) s := by
  sorry
