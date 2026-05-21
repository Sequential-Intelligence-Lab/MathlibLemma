import Mathlib

lemma lowerCrossingTime_le_of_upcrossingsBefore_le
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} {ω : Ω}
    (hab : a < b)
    (h : upcrossingsBefore a b f N ω ≤ n) :
    N ≤ lowerCrossingTime a b f N n ω := by
  sorry
