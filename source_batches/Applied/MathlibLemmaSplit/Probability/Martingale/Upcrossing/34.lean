import Mathlib

-- Lemmas about upcrossingStrat

lemma upcrossingStrat_support_subset
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} (ω : Ω) :
    {n | upcrossingStrat a b f N n ω ≠ 0} ⊆ Set.Icc 0 N := by
  sorry
