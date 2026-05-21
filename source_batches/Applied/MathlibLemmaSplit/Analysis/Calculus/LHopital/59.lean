import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma integrable_ratio_of_integrable_deriv
    {f g f' g' : ℝ → ℝ} {μ : Measure ℝ}
    (hf : ∀ᵐ x ∂μ, HasDerivAt f (f' x) x)
    (hg : ∀ᵐ x ∂μ, HasDerivAt g (g' x) x)
    (hg0 : ∀ᵐ x ∂μ, g x ≠ 0)
    (hint : Integrable f' μ)
    (hintg : Integrable g' μ) :
    Integrable (fun x => f x / g x) μ := by
  sorry
