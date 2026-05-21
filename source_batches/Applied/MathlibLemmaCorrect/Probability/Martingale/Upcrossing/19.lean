import Mathlib

lemma lowerCrossingTime_le_of_le_left
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ}
    {n m : ℕ} {ω : Ω} (h : m ≤ n) :
    lowerCrossingTime a b f N m ω ≤ lowerCrossingTime a b f N n ω := by
  sorry
