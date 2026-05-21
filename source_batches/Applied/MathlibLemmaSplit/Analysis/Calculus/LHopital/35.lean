import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma deriv_tendsto_slope_nhds
    {f : ℝ → ℝ} {a : ℝ}
    (hdf : ∀ᶠ x in 𝓝 a, DifferentiableAt ℝ f x) :
    Tendsto (fun x => (f x - f a) / (x - a)) (𝓝[≠] a) (𝓝 (deriv f a)) := by
  sorry
