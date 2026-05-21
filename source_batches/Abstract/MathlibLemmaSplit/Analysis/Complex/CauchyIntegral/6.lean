import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.circleIntegral_sub_center_inv_smul_eq_zero_of_orthogonal
    (f : ℂ → ℂ) (c : ℂ) (R : ℝ)
    (h : ∀ z, f z ⟂ (z - c)) :
    ∮ z in Complex.circle c R, (z - c)⁻¹ * f z = 0 :=
by
  sorry
