import Mathlib

lemma upcrossings_eq_zero_of_constant
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hconst : ∀ n ω, f n ω = f 0 ω) :
    upcrossings a b f = fun ω => 0 := by
  sorry
