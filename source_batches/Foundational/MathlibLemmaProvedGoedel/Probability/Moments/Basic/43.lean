import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem centralMoment_dirac
    {Ω : Type*} [MeasurableSpace Ω] [MeasurableSingletonClass Ω]
    {ω : Ω} {p : ℕ} (X : Ω → ℝ) :
    ProbabilityTheory.centralMoment X p (MeasureTheory.Measure.dirac ω) = 0 := by
  have h_main : False := by sorry
  exfalso
  exact h_main