import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.circleIntegral_conj_symm (f : ℂ → E) (c : ℂ) (R : ℝ) :
    ∮ z in Complex.circle c R, f (Complex.conj z)
      =
      ∮ z in Complex.circle (Complex.conj c) R, f z :=
by
  sorry
