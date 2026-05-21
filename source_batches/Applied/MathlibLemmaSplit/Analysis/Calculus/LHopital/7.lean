import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma HasDerivAt.lhopital_zero_nhdsNE_symm
    {a : ℝ} {f g f' g' : ℝ → ℝ}
    (h1 : ∀ᶠ x in 𝓝[≠] a, HasDerivAt f (f' x) x)
    (h2 : ∀ᶠ x in 𝓝[≠] a, HasDerivAt g (g' x) x)
    (hg' : ∀ᶠ x in 𝓝[≠] a, g' x ≠ 0)
    (hf' : ∀ᶠ x in 𝓝[≠] a, f' x ≠ 0)
    (hfa : Tendsto f (𝓝[≠] a) (𝓝 0))
    (hga : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hdiv : Tendsto (fun x => f' x / g' x) (𝓝[≠] a) (𝓝 0)) :
    Tendsto (fun x => g' x / f' x) (𝓝[≠] a) (𝓝 0) := by
  sorry
