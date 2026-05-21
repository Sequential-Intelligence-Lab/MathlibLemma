import Mathlib

lemma stoppedValue_upperCrossingTime_le
    {Ω} {m0 : MeasurableSpace Ω} {f : ℕ → Ω → ℝ} {N n : ℕ}
    {a b : ℝ} {ω : Ω} :
    stoppedValue f (fun ω ↦ (upperCrossingTime a b f N n ω : ℕ)) ω ≤
      max (f N ω) b := by
  sorry
