import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.Even.sum_eq_two_sum_half {N : ℕ} [NeZero N]
    {f : ZMod N → ℂ} (hf : f.Even) (hodd : N % 2 = 1) :
    ∑ x : ZMod N, f x =
      2 * ∑ x : ZMod N, f x * (if x.val < N / 2 then 1 else 0) := by
  sorry

/-! ### Zeta and L-function special value style lemmas -/
