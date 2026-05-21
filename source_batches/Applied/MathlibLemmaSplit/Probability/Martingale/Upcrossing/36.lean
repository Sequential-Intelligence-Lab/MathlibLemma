import Mathlib

lemma upcrossingStrat_zero_outside_interval
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} {ω : Ω}
    (h : ∀ k < N, f k ω ∉ Set.Icc a b) :
    upcrossingStrat a b f N = 0 := by
  sorry
