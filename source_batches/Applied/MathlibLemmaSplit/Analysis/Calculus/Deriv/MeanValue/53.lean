import Mathlib

lemma strictConvexOn_of_deriv2_pos {f : ℝ → ℝ} {a b : ℝ}
    (hfC : ContinuousOn f (Set.Icc a b))
    (hfd1 : DifferentiableOn ℝ f (Set.Ioo a b))
    (hfd2 : DifferentiableOn ℝ (fun x => deriv f x) (Set.Ioo a b))
    (hpos : ∀ x ∈ Set.Ioo a b, 0 < deriv (fun x => deriv f x) x) :
    StrictConvexOn ℝ (Set.Icc a b) f := by
  sorry
