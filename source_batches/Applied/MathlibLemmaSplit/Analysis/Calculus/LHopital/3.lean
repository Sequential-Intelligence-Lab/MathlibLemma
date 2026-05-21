import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma HasDerivAt.lhopital_zero_nhdsNE_of_stronger_rate
    {a : ℝ} {f g f' g' : ℝ → ℝ} {l : Filter ℝ}
    (hff' : ∀ᶠ x in 𝓝[≠] a, HasDerivAt f (f' x) x)
    (hgg' : ∀ᶠ x in 𝓝[≠] a, HasDerivAt g (g' x) x)
    (hg' : ∀ᶠ x in 𝓝[≠] a, g' x ≠ 0)
    (hfa : Tendsto f (𝓝[≠] a) (𝓝 0))
    (hga : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hf'o : Tendsto (fun x => f' x / g' x) (𝓝[≠] a) l)
    (hsmall : ∀ᶠ x in 𝓝[≠] a, ‖f' x / g' x‖ ≤ ‖f x / g x‖) :
    Tendsto (fun x => f x / g x) (𝓝[≠] a) l := by
  sorry
