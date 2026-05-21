import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.circleIntegral_sub_center_inv_smul_isometry
    (f : ℂ → E) (c z₀ : ℂ) (R : ℝ) (h : Isometry fun z : ℂ => z + c) :
    (∮ z in Complex.circle z₀ R, (z - c)⁻¹ • f z)
      =
      ∮ z in Complex.circle (z₀ + c) R, (z - (c + c))⁻¹ • f (z - c) :=
by
  sorry
