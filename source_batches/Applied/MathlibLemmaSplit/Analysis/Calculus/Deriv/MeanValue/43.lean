import Mathlib

lemma strictMonoOn_of_deriv_ge_pos {f : ℝ → ℝ} {s : Set ℝ} {c : ℝ}
    (hc : 0 < c)
    (hf : ContinuousOn f s)
    (hfd : DifferentiableOn ℝ f s)
    (hderiv : ∀ x ∈ s, c ≤ deriv f x) :
    StrictMonoOn f s := by
  sorry
