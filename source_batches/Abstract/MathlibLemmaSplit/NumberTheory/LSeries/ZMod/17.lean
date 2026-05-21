import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma hurwitzZeta_strictMono_re_on_real_line {a : ℝ} (ha : 0 < a) :
    StrictMono fun s : ℝ ↦ (hurwitzZeta (a : ℂ) (s : ℂ)).re := by
  sorry
