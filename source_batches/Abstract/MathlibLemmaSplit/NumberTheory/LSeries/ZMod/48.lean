import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma riemannZeta_at_even_nat (k : ℕ) :
    riemannZeta (2 * (k+1)) =
      ((-1) ^ (k+1) * (2 * π) ^ (2 * (k+1)) /
        ((2 * (2 * (k+1))!) : ℂ)) *
        (Bernoulli (2 * (k+1))) := by
  sorry
