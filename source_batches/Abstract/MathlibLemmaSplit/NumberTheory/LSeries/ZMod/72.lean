import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma LFunction_as_Mellin_theta {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) (s : ℂ) :
    ZMod.LFunction Φ s =
      (1 / Γ s) *
      ∫ x in (0 : ℝ)..∞, x ^ (s - 1) *
        (∑ j : ZMod N, Φ j * Complex.exp (-π * (x * j.val / N) ^ 2)) := by
  sorry

/-! ### Probability-style lemma using characters on ZMod -/
