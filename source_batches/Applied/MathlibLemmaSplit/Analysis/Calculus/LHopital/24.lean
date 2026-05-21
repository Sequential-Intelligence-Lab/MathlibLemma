import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma deriv.lhopital_zero_nhdsNE_nonneg
    {a : ℝ} {f g : ℝ → ℝ}
    (hdf : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ g x)
    (hg'0 : ∀ᶠ x in 𝓝[≠] a, 0 < deriv g x)
    (hfa : Tendsto f (𝓝[≠] a) (𝓝 0))
    (hga : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hdiv_nonneg : ∀ᶠ x in 𝓝[≠] a, 0 ≤ deriv f x / deriv g x) :
    ∀ᶠ x in 𝓝[≠] a, 0 ≤ f x / g x := by
  sorry
