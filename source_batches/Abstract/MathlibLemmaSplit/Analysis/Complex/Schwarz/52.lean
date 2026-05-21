import Mathlib

/-- A holomorphic function on the unit disk with image contained in a line `ℝ`-affine subspace
of `ℂ` is either constant or maps the disk into that line as a complex affine map. -/
lemma eqOn_affine_or_const_of_image_in_real_line
    {f : ℂ → ℂ} {a b : ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (hImage : f '' (Metric.ball 0 1) ⊆ {z : ℂ | ∃ t : ℝ, z = a + t • b}) :
    (∃ c : ℂ, Set.EqOn f (fun _ => c) (Metric.ball 0 1)) ∨
      ∃ α β : ℂ, Set.EqOn f (fun z => α * z + β) (Metric.ball 0 1) := by
  sorry
