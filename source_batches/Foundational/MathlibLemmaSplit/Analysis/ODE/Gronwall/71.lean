import Mathlib

lemma ODE_solution_unique_of_mem_Icc_and_eq_at_point
    {v : ℝ → E → E} {s : ℝ → Set E} {K : ℝ≥0}
    {f g : ℝ → E} {a b t₀ : ℝ}
    (hv : ∀ t ∈ Ioo a b, LipschitzOnWith K (v t) (s t))
    (hf : ∀ t ∈ Ioo a b, HasDerivAt f (v t (f t)) t ∧ f t ∈ s t)
    (hg : ∀ t ∈ Ioo a b, HasDerivAt g (v t (g t)) t ∧ g t ∈ s t)
    (ht₀ : t₀ ∈ Ioo a b) (heq : f t₀ = g t₀) :
    EqOn f g (Icc a b) := by
  sorry
