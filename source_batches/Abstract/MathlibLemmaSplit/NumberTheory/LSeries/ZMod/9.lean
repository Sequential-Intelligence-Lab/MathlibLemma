import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma hurwitzZeta_add_int (a : ℂ) (n : ℤ) (s : ℂ) :
    hurwitzZeta (a + n) s =
      ∑ i in Finset.range n.natAbs, 1 / (a + i * (Int.sign n) : ℂ) ^ s
        + hurwitzZeta a s := by
  sorry
