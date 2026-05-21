import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma HasDerivAt.lhopital_zero_nhdsNE_of_tendsto_sub
    {a : ℝ} {f g f' g' : ℝ → ℝ}
    (hff' : ∀ᶠ x in 𝓝[≠] a, HasDerivAt f (f' x) x)
    (hgg' : ∀ᶠ x in 𝓝[≠] a, HasDerivAt g (g' x) x)
    (hg' : ∀ᶠ x in 𝓝[≠] a, g' x ≠ 0)
    (hlim : Tendsto (fun x => f x - g x) (𝓝[≠] a) (𝓝 0))
    (hga : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hdiv : Tendsto (fun x => (f' x - g' x) / g' x) (𝓝[≠] a) (𝓝 0)) :
    Tendsto (fun x => (f x - g x) / g x) (𝓝[≠] a) (𝓝 0) := by
  sorry
