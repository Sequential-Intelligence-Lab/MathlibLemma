import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma deriv.lhopital_zero_atTop_of_monotone
    {f g : ℝ → ℝ}
    (hdf : ∀ᶠ x in atTop, DifferentiableAt ℝ f x)
    (hdg : ∀ᶠ x in atTop, DifferentiableAt ℝ g x)
    (hmono : ∀ᶠ x in atTop, Monotone g)
    (hg' : ∀ᶠ x in atTop, deriv g x ≠ 0)
    (hftop : Tendsto f atTop (𝓝 0))
    (hgtop : Tendsto g atTop (𝓝 0))
    (hdiv : Tendsto (fun x => deriv f x / deriv g x) atTop atTop) :
    Tendsto (fun x => f x / g x) atTop atTop := by
  sorry

/-
  Interaction lemmas between L'Hôpital’s rule and integrals, series, inequalities, etc.
-/
