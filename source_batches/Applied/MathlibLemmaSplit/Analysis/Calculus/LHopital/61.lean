import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma deriv_lhopital_pow
    {f g : ℝ → ℝ} {a : ℝ} {n : ℕ}
    (hdf : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ g x)
    (hg0 : ∀ᶠ x in 𝓝[≠] a, deriv g x ≠ 0)
    (hf0 : Tendsto f (𝓝[≠] a) (𝓝 0))
    (hg0' : Tendsto g (𝓝[≠] a) (𝓝 0))
    (hdiv : Tendsto (fun x => deriv f x / deriv g x) (𝓝[≠] a) (𝓝 0)) :
    Tendsto (fun x => (f x)^(n+1) / (g x)^(n+1)) (𝓝[≠] a) (𝓝 0) := by
  sorry
