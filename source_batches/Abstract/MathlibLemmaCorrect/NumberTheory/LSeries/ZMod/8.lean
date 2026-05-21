import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma hurwitzZeta_eq_series {a s : ℂ} (ha : 0 ≤ a.re ∧ a.re < 1) (hs : 1 < s.re) :
    hurwitzZeta a s = ∑' n : ℕ, 1 / (n + a) ^ s := by
  sorry
