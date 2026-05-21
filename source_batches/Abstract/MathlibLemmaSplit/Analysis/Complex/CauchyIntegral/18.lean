import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.circleIntegral_zero_of_holomorphic_on_punctured_disk
    {f : ℂ → E} {c : ℂ} {R : ℝ}
    (hR : 0 < R)
    (hf : AnalyticOn ℂ f {z | z ≠ c})
    (h_growth : ∀ᶠ z in atTop, ‖f z‖ ≤ ‖z‖⁻¹) :
    ∮ z in Complex.circle c R, f z = 0 :=
by
  sorry

/-! #### Basic lemmas about balls, spheres, and closed balls in ℂ -/
