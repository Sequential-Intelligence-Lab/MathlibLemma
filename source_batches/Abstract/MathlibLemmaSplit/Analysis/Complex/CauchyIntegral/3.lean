import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.circleIntegral_smul_comm (c : ℂ) (f : ℂ → E) (z₀ : ℂ) (R : ℝ) :
    (∮ z in Complex.circle z₀ R, c • f z) = c • ∮ z in Complex.circle z₀ R, f z :=
by
  sorry
