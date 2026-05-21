import Mathlib

lemma ODE_solution_norm_bounded_of_bounded_rhs
    {v : ℝ → E → E} {K : ℝ≥0}
    {f : ℝ → E} {a b : ℝ} {M C : ℝ}
    (hv : ∀ t, LipschitzWith K (v t))
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ t ∈ Ico a b, HasDerivWithinAt f (v t (f t)) (Ici t) t)
    (h0 : ‖f a‖ ≤ M)
    (bound : ∀ t ∈ Ico a b, ‖v t (f t)‖ ≤ K * ‖f t‖ + C) :
    ∀ t ∈ Icc a b, ‖f t‖ ≤ gronwallBound M K C (t - a) := by
  sorry
