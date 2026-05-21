import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma HasDerivAt.lhopital_zero_nhdsNE_le
    {a : ℝ} {f g f' g' : ℝ → ℝ}
    (hff' : ∀ᶠ x in 𝓝[≠] a, HasDerivAt f (f' x) x)
    (hgg' : ∀ᶠ x in 𝓝[≠] a, HasDerivAt g (g' x) x)
    (hg'0 : ∀ᶠ x in 𝓝[≠] a, 0 < g' x)
    (hfa : Tendsto f (𝓝[≠] a) (𝓝 0))
    (hga : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hineq : ∀ᶠ x in 𝓝[≠] a, f' x ≤ g' x) :
    ∀ᶠ x in 𝓝[≠] a, f x ≤ g x := by
  sorry
