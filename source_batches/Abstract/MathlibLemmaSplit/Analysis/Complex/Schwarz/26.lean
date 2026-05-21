import Mathlib

/-- If a holomorphic map from `ℂ` to `ℂ` has derivative of constant modulus and is not constant,
then it is an affine map with derivative of that modulus times a unit complex number. -/
lemma eqOn_affine_of_deriv_constant_norm
    {f : ℂ → ℂ} {U : Set ℂ} {L : ℝ}
    (hUopen : IsOpen U) (hUconn : IsConnected U)
    (hDiff : DifferentiableOn ℂ f U)
    (hderiv_nonconst : ∃ z₁ z₂ ∈ U, deriv f z₁ ≠ deriv f z₂)
    (hderiv_norm : ∀ z ∈ U, ‖deriv f z‖ = L) :
    ∃ a b : ℂ, ‖a‖ = L ∧ Set.EqOn f (fun z => a * z + b) U := by
  sorry
