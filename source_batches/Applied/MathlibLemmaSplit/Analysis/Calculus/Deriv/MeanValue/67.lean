import Mathlib

lemma derivWithin_continuous_of_differentiableOn {f : ℝ → ℝ} {s : Set ℝ}
    (hfd : DifferentiableOn ℝ f s)
    (hsopen : IsOpen s) :
    ContinuousOn (fun x => derivWithin f s x) s := by
  sorry
