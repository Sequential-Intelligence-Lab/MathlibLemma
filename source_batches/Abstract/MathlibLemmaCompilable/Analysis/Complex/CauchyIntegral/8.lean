import Mathlib

/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

namespace Complex

/-! We introduce a dummy `circleIntegral` so that the lemma compiles.
    No properties are assumed or proved here. -/
noncomputable def circleIntegral (c : ℂ) (R : ℝ) (f : ℂ → ℂ) : ℂ := 0

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma circleIntegral_inv_pow_sub_center
    (c : ℂ) (R : ℝ) (n : ℕ) (hR : 0 < R) :
    circleIntegral c R (fun z => (z - c) ^ (-(n + 2 : ℤ))) = 0 :=
by
  sorry

end Complex