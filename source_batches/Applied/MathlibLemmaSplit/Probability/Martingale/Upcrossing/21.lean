import Mathlib

lemma lowerCrossingTime_strictMono
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} (ω : Ω) (hab : a < b) :
    StrictMono fun n => lowerCrossingTime a b f N n ω := by
  sorry
