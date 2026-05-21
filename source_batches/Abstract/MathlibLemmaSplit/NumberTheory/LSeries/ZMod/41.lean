import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.completedLFunction_symmetry_real_axis {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) (s : ℂ) :
    ZMod.completedLFunction Φ s =
      Complex.conj (ZMod.completedLFunction Φ (Complex.conj s)) := by
  sorry

/-! ### Even / Odd functions on `ZMod` and interactions -/
