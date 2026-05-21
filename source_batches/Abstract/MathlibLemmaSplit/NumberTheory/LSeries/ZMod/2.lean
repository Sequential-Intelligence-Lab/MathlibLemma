import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma Complex.hasDerivAt_logGamma {z : ℂ} (hz : z ∉ Set.Icc (0 : ℝ) 1) :
    HasDerivAt (fun w ↦ Complex.log (Γ w)) (Γ' z / Γ z) z := by
  sorry
