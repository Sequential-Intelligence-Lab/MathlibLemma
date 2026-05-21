import Mathlib

-- Lemmas about upcrossings (∞-valued)

lemma upcrossings_le_upcrossingsBefore_succ
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {ω : Ω} :
    upcrossings a b f ω ≤
      ⨆ N, (upcrossingsBefore a b f (N+1) ω : ℝ≥0∞) := by
  sorry
