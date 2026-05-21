import Mathlib

lemma stoppedValue_between_crossings_mem_Icc
    {Ω} {m0 : MeasurableSpace Ω} {f : ℕ → Ω → ℝ} {N n : ℕ}
    {a b : ℝ} {ω : Ω} (h : a ≤ b) :
    stoppedValue f (fun ω ↦ (lowerCrossingTime a b f N n ω : ℕ)) ω ∈ Set.Icc a b := by
  sorry
