import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.completedLFunction_functional_equation_pair {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ)
    (hΦe : Φ.Even) (hΦo : Φ.Odd) (s : ℂ) :
    ZMod.completedLFunction (fun x ↦ Φ x + Φ (-x)) (1 - s) =
      N ^ (s - 1) * ZMod.completedLFunction (ZMod.𝓕 Φ) s := by
  sorry
