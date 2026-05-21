import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma ae_hasDerivAt_of_lhopital
    {f g f' g' : ℝ → ℝ} {μ : Measure ℝ}
    (hf : ∀ᵐ x ∂μ, HasDerivAt f (f' x) x)
    (hg : ∀ᵐ x ∂μ, HasDerivAt g (g' x) x)
    (hg0 : ∀ᵐ x ∂μ, g' x ≠ 0) :
    ∀ᵐ x ∂μ, HasDerivAt (fun y => f y / g y) (fun y => (f' y * g y - f y * g' y) / (g y)^2) x := by
  sorry
