import Mathlib

/-- If a function from `ℝ` to `ℝ` is locally uniformly continuous and globally bounded
on compact sets, then it is globally uniformly continuous. -/
lemma UniformContinuous_of_locally_uniformContinuous_bounded
    {f : ℝ → ℝ}
    (hloc : ∀ x, ∃ r > 0, UniformContinuousOn f (Metric.ball x r))
    (hK : ∀ K : Set ℝ, IsCompact K → ∃ L, ∀ x ∈ K, ∀ y ∈ K, |f x - f y| ≤ L * |x - y|) :
    UniformContinuous f := by
  sorry
