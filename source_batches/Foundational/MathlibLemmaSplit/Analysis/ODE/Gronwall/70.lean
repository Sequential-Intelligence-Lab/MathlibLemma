import Mathlib

lemma ODE_solution_unique_of_mem_Icc_and_eq_at_two_points
    {v : ℝ → E → E} {s : ℝ → Set E} {K : ℝ≥0}
    {f g : ℝ → E} {a b t₁ t₂ : ℝ}
    (hv : ∀ t ∈ Ioo a b, LipschitzOnWith K (v t) (s t))
    (hf : ∀ t ∈ Ioo a b, HasDerivAt f (v t (f t)) t ∧ f t ∈ s t)
    (hg : ∀ t ∈ Ioo a b, HasDerivAt g (v t (g t)) t ∧ g t ∈ s t)
    (ht₁ : t₁ ∈ Ioo a b) (ht₂ : t₂ ∈ Ioo a b)
    (heq₁ : f t₁ = g t₁) (heq₂ : f t₂ = g t₂) :
    EqOn f g (Ioo a b) := by
  sorry
