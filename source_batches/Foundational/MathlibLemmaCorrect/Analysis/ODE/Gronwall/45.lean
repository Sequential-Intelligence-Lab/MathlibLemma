import Mathlib

lemma ODE_solution_unique_of_mem_closed_ball
    {v : ℝ → E → E} {K : ℝ≥0} {R : ℝ}
    {f g : ℝ → E} {a b t₀ : ℝ}
    (hv : ∀ t ∈ Icc a b, LipschitzOnWith K (v t) (Metric.closedBall (f t₀) R))
    (hf : ∀ t ∈ Icc a b, HasDerivAt f (v t (f t)) t ∧ dist (f t) (f t₀) ≤ R)
    (hg : ∀ t ∈ Icc a b, HasDerivAt g (v t (g t)) t ∧ dist (g t) (f t₀) ≤ R)
    (ht₀ : t₀ ∈ Icc a b)
    (h0 : f t₀ = g t₀) :
    EqOn f g (Icc a b) := by
  sorry
