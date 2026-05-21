import Mathlib

lemma ODE_solution_unique_local'
    {v : ℝ → E → E} {s : ℝ → Set E} {K : ℝ≥0}
    {f g : ℝ → E} {t₀ : ℝ}
    (hv : ∀ᶠ t in 𝓝 t₀, LipschitzWith K (v t))
    (hf : ∀ᶠ t in 𝓝 t₀, HasDerivAt f (v t (f t)) t)
    (hg : ∀ᶠ t in 𝓝 t₀, HasDerivAt g (v t (g t)) t)
    (h0 : f t₀ = g t₀) :
    f =ᶠ[𝓝 t₀] g := by
  sorry
