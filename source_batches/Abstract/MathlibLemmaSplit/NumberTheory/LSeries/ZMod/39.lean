import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.completedLFunction_hasSymmetricZeros {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ)
    (hΦ : Φ.Even)
    {ρ : ℂ} (hρ : ZMod.completedLFunction Φ ρ = 0) :
    ZMod.completedLFunction Φ (1 - ρ) = 0 := by
  sorry
