import Mathlib

lemma upcrossings_finite_of_bounded
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {ω : Ω}
    (h : ∃ K, ∀ N, upcrossingsBefore a b f N ω ≤ K) :
    upcrossings a b f ω < ∞ := by
  sorry
