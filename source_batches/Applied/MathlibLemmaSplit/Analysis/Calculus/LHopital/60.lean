import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma integrable_ratio_of_lhopital_zero
    {f g f' g' : ℝ → ℝ} {μ : Measure ℝ}
    (hf : ∀ᵐ x ∂μ, HasDerivAt f (f' x) x)
    (hg : ∀ᵐ x ∂μ, HasDerivAt g (g' x) x)
    (hg0 : ∀ᵐ x ∂μ, g x ≠ 0)
    (hdiv : Integrable (fun x => f' x / g' x) μ)
    (hfa : ∀ᵐ x ∂μ, f x = 0 → g x = 0) :
    Integrable (fun x => f x / g x) μ := by
  sorry

/-
  Some lemmas combining L'Hôpital with power/exponential/logarithm functions.
-/
