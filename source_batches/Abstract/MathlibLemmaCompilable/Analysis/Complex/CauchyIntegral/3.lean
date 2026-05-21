import Mathlib

/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

namespace Complex

/-!
We declare a dummy `circleIntegral` so that the lemma type-checks.
This is only to make the file compile; it is left `sorry`.
-/
noncomputable def circleIntegral (f : ℂ → E) (z₀ : ℂ) (R : ℝ) : E := by
  sorry

/-- Circle integral commutes with scalar multiplication (statement only). -/
lemma circleIntegral_smul_comm (c : ℂ) (f : ℂ → E) (z₀ : ℂ) (R : ℝ) :
    circleIntegral (fun z => c • f z) z₀ R =
      c • circleIntegral f z₀ R :=
by
  sorry

end Complex