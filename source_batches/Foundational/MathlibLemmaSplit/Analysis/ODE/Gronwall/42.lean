import Mathlib

lemma ODE_solution_unique_on_Univ
    {v : ℝ → E → E} {K : ℝ≥0}
    {f g : ℝ → E} {t₀ : ℝ}
    (hv : ∀ t, LipschitzWith K (v t))
    (hf : ∀ t, HasDerivAt f (v t (f t)) t)
    (hg : ∀ t, HasDerivAt g (v t (g t)) t)
    (h0 : f t₀ = g t₀) :
    f = g := by
  sorry
