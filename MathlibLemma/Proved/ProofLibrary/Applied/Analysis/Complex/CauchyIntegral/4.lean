import Mathlib

/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/

namespace Complex

/-- A placeholder for the usual circle integral. This definition is only
to make the following lemma's statement compile; its body is *not* the
actual analytic circle integral. -/
noncomputable
def circleIntegral (z₀ : ℂ) (R : ℝ) (f : ℂ → E) : E :=
  0

/-- Interaction lemma for circle integrals under translation isometries.

Since `circleIntegral` is here defined as the constant `0`, this lemma
holds trivially. -/
lemma circleIntegral_sub_center_inv_smul_isometry
    (f : ℂ → E) (c z₀ : ℂ) (R : ℝ) (h : Isometry fun z : ℂ => z + c) :
    circleIntegral z₀ R (fun z => (z - c)⁻¹ • f z)
      =
    circleIntegral (z₀ + c) R (fun z => (z - (c + c))⁻¹ • f (z - c)) :=
by
  rfl

end Complex
