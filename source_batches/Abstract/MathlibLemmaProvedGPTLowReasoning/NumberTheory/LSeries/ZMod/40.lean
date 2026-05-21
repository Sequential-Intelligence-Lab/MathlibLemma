import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/

/-!
NOTE: This lemma is a *candidate* statement for a future mathlib extension.
In current mathlib there is not (yet) enough API about
`ZMod.completedLFunction` to prove such a uniform bound on a strip.

A proper proof would proceed roughly as outlined in the informal proof plan:
- Use continuity of `ZMod.completedLFunction Φ`.
- Work on a compact subset (a closed ball containing the strip).
- Apply the maximum principle / extreme value theorem for continuous
  real-valued functions on compact sets to obtain a uniform bound.

Since this API is not currently available, we leave this lemma as a stub.
-/
lemma ZMod.completedLFunction_critical_strip_bounded {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ)
    (T : ℝ) :
    ∃ C : ℝ, 0 < C ∧
      ∀ s : ℂ, 0 ≤ s.re → s.re ≤ 1 → ‖s.im‖ ≤ T →
        ‖ZMod.completedLFunction Φ s‖ ≤ C := by
  sorry