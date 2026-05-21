import Mathlib

lemma strictConcaveOn_of_deriv2_neg {f : ℝ → ℝ} {a b : ℝ}
    (hfC : ContinuousOn f (Set.Icc a b))
    (hfd1 : DifferentiableOn ℝ f (Set.Ioo a b))
    (hfd2 : DifferentiableOn ℝ (fun x => deriv f x) (Set.Ioo a b))
    (hneg : ∀ x ∈ Set.Ioo a b, deriv (fun x => deriv f x) x < 0) :
    StrictConcaveOn ℝ (Set.Icc a b) f := by
  sorry
