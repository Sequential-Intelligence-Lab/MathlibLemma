import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma deriv_lhopital_log
    {f g : ℝ → ℝ} {a : ℝ}
    (hdf : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in 𝓝[≠] a, DifferentiableAt ℝ g x)
    (hposf : ∀ᶠ x in 𝓝[≠] a, 0 < f x)
    (hposg : ∀ᶠ x in 𝓝[≠] a, 0 < g x)
    (hg0 : ∀ᶠ x in 𝓝[≠] a, deriv g x ≠ 0)
    (hfa : Tendsto f (𝓝[≠] a) (𝓝 1))
    (hga : Tendsto g (𝓝[≠] a) (𝓝 1))
    (hdiv : Tendsto (fun x => deriv f x / (f x * (deriv g x / g x))) (𝓝[≠] a) (𝓝 1)) :
    Tendsto (fun x => Real.log (f x) / Real.log (g x)) (𝓝[≠] a) (𝓝 1) := by
  sorry

/-
  A few lemmas about higher derivatives and repeated L'Hôpital applications.
-/
