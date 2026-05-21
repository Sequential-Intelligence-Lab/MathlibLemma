import Mathlib

lemma upperCrossingTime_increasing_in_b
    {Ω} {f : ℕ → Ω → ℝ} {a b₁ b₂ : ℝ}
    (hb : b₁ ≤ b₂) {N n : ℕ} {ω : Ω} :
    upperCrossingTime a b₂ f N n ω ≤ upperCrossingTime a b₁ f N n ω := by
  sorry
