import Mathlib

lemma stoppedValue_lowerCrossingTime_ge
    {Ω} {m0 : MeasurableSpace Ω} {f : ℕ → Ω → ℝ} {N n : ℕ}
    {a b : ℝ} {ω : Ω} :
    min (f N ω) a ≤
      stoppedValue f (fun ω ↦ (lowerCrossingTime a b f N n ω : ℕ)) ω := by
  sorry
