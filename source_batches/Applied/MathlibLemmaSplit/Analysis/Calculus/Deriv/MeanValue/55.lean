import Mathlib

lemma deriv_integral_eq {f g : ℝ → ℝ} {a : ℝ}
    (hcont : ContinuousOn g (Set.Icc a a))
    (hfd : DifferentiableOn ℝ f (Set.Icc a a))
    (hint : IntervalIntegrable (fun y => g y * deriv f y) Filter.volume a a) :
    deriv (fun x => ∫ y in a..x, g y * deriv f y) a = g a * deriv f a := by
  sorry
