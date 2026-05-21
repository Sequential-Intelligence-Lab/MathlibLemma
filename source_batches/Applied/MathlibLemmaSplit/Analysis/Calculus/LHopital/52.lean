import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma HasDerivAt.lhopital_norm_control
    {f g f' g' : ℝ → ℝ} {a : ℝ}
    (hff : ∀ᶠ x in 𝓝[≠] a, HasDerivAt f (f' x) x)
    (hgg : ∀ᶠ x in 𝓝[≠] a, HasDerivAt g (g' x) x)
    (hg0 : ∀ᶠ x in 𝓝[≠] a, g' x ≠ 0)
    (hfa : Tendsto f (𝓝[≠] a) (𝓝 0))
    (hga : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hdiv : Tendsto (fun x => f' x / g' x) (𝓝[≠] a) (𝓝 0)) :
    Tendsto (fun x => (‖f x‖ + ‖g x‖) * ‖f x / g x‖) (𝓝[≠] a) (𝓝 0) := by
  sorry

/-
  A few lemmas about converting between different `nhdsWithin` flavors used in the file.
-/
