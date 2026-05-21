import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma HasDerivAt.tendsto_inv_slope
    {f : ℝ → ℝ} {f' : ℝ} {a : ℝ}
    (hf : HasDerivAt f f' a) (h' : f' ≠ 0) :
    Tendsto (fun x => (x - a) / (f x - f a)) (𝓝[≠] a) (𝓝 (1 / f')) := by
  sorry
