import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma deriv.lhopital_zero_nhds_of_hasDerivAt
    {a : ℝ} {f g : ℝ → ℝ} {f' g' : ℝ}
    (hf : HasDerivAt f f' a)
    (hg : HasDerivAt g g' a)
    (hg'0 : g' ≠ 0)
    (hfa : Tendsto f (𝓝 a) (𝓝 0))
    (hga : Tendsto g (𝓝 a) (𝓝 0)) :
    Tendsto (fun x => f x / g x) (𝓝[≠] a) (𝓝 (f' / g')) := by
  sorry
