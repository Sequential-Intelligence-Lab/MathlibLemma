import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.dft_isometry_L2 {N : ℕ} [NeZero N] :
    Isometry
      (fun Φ : ZMod N → ℂ ↦ (N : ℝ)⁻¹ / 2 • ZMod.𝓕 Φ) := by
  sorry
