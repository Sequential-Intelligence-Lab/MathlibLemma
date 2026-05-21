import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma Complex.cpow_bound_of_re_pos {z w : ℂ}
    (hz : 0 < z.re) (hw : 0 ≤ w.re) :
    ‖z ^ w‖ ≤ ‖z‖ ^ w.re := by
  sorry
