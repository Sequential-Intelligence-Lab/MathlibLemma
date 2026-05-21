import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma HasDerivAt.comp_tendsto_nhdsWithin
    {f g : ℝ → ℝ} {f' : ℝ} {a : ℝ} {s : Set ℝ}
    (hg : Tendsto g (𝓝[≠] a) (𝓝 a))
    (hf : HasDerivAt f f' a) :
    Tendsto (fun x => (f (g x) - f (g a)) / (g x - g a)) (𝓝[≠] a) (𝓝 f') := by
  sorry
