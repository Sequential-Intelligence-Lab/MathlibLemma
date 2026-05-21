import Mathlib

lemma upperCrossingTime_strictMono
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} (ω : Ω) (hab : a < b) :
    StrictMono fun n => upperCrossingTime a b f N n ω := by
  sorry
