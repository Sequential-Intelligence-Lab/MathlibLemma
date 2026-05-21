import Mathlib

lemma lowerCrossingTime_decreasing_in_a
    {Ω} {f : ℕ → Ω → ℝ} {a₁ a₂ b : ℝ}
    (ha : a₁ ≤ a₂) {N n : ℕ} {ω : Ω} :
    lowerCrossingTime a₁ b f N n ω ≤ lowerCrossingTime a₂ b f N n ω := by
  sorry
