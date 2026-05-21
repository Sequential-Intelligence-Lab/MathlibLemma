import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma deriv.tendsto_ratio_sub_limit
    {f g : ℝ → ℝ} {a L : ℝ}
    (hdf : ∀ᶠ x in 𝓝 a, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in 𝓝 a, DifferentiableAt ℝ g x)
    (hg0 : deriv g a ≠ 0)
    (hL : L = deriv f a / deriv g a) :
    Tendsto (fun x => f x / g x - L) (𝓝[≠] a) (𝓝 0) := by
  sorry
