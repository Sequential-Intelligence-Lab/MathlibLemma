import Mathlib

-- Lemmas about crossing times specifically

lemma upperCrossingTime_le_of_le_left
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ}
    {n m : ℕ} {ω : Ω} (h : m ≤ n) :
    upperCrossingTime a b f N m ω ≤ upperCrossingTime a b f N n ω := by
  sorry
