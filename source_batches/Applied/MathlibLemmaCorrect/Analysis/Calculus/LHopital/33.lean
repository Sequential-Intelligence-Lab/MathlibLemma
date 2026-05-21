import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma HasDerivAt.tendsto_ratio_sub
    {f g : ℝ → ℝ} {f' g' : ℝ} {a : ℝ}
    (hf : HasDerivAt f f' a)
    (hg : HasDerivAt g g' a)
    (hg0 : g' ≠ 0) :
    Tendsto (fun x => (f x - f a) / (g x - g a)) (𝓝[≠] a) (𝓝 (f' / g')) := by
  sorry
