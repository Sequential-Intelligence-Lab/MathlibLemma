import Mathlib

lemma upcrossings_eq_iSup_nat
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {ω : Ω} :
    upcrossings a b f ω = ⨆ N : ℕ, (upcrossingsBefore a b f N ω : ℝ≥0∞) := by
  sorry
