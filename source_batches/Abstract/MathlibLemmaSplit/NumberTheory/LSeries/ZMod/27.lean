import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.dft_involution_scaled {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) :
    ZMod.𝓕 (ZMod.𝓕 Φ) = fun x ↦ N • Φ (-x) := by
  sorry
