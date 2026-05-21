import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open MeasureTheory

open scoped ENNReal

lemma ProbabilityMeasure.isRadon
    {Ω : Type*} [TopologicalSpace Ω] [CompactSpace Ω]
    [MeasurableSpace Ω] [BorelSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    (μ : MeasureTheory.Measure Ω) Set.univ < ⊤ := by
  have h1 : (μ : Measure Ω) Set.univ = 1 := by 
    simpa using μ.measure_univ
  rw [h1]
  simp
