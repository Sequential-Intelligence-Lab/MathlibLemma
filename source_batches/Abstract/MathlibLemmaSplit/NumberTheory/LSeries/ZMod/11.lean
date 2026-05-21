import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma hurwitzZeta_reflection_special (a : ℂ) (n : ℕ) :
    hurwitzZeta a (1 - (2 * n : ℕ)) =
      (-1) ^ n * (2 * π) ^ (2 * n) /
        ((2 * (2 * n)!) : ℂ) *
        (∑ k : ℕ in Finset.range (2 * n), Bernoulli k * a ^ (2 * n - k)) := by
  sorry
