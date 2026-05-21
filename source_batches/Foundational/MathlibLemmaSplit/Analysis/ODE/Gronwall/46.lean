import Mathlib

lemma ODE_solution_unique_of_mem_closedBall_time_dependent
    {v : ℝ → E → E} {s : ℝ → Set E} {K : ℝ≥0} {R : ℝ}
    {f g : ℝ → E} {a b t₀ : ℝ}
    (hv : ∀ t ∈ Icc a b, LipschitzOnWith K (v t) (s t))
    (hs : ∀ t ∈ Icc a b, s t ⊆ Metric.closedBall (f t₀) R)
    (hf : ∀ t ∈ Icc a b, HasDerivAt f (v t (f t)) t ∧ f t ∈ s t)
    (hg : ∀ t ∈ Icc a b, HasDerivAt g (v t (g t)) t ∧ g t ∈ s t)
    (ht₀ : t₀ ∈ Icc a b)
    (h0 : f t₀ = g t₀) :
    EqOn f g (Icc a b) := by
  sorry
