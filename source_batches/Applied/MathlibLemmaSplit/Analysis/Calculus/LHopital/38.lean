import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma HasDerivAt.inv_fun_tendsto
    {f : ℝ → ℝ} {f' : ℝ} {a : ℝ}
    (hf : HasDerivAt f f' a)
    (hmono : StrictMono f)
    (hcont : ContinuousAt f a)
    (h0 : f' ≠ 0) :
    ∃ g, (HasDerivAt g (1 / f') (f a)) ∧
      Tendsto g (𝓝 (f a)) (𝓝 a) := by
  sorry
