import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma expZeta_shift_integer (a : ℂ) (k : ℤ) (s : ℂ) :
    expZeta (a + k) s =
      expZeta a s +
        ∑ i in Finset.range k.natAbs,
          (Complex.exp (2 * π * Complex.I * (a + i * Int.sign k)) / (a + i * Int.sign k) ^ s) := by
  sorry
