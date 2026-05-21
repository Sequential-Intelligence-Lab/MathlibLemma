import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma ProbabilityMeasure.isRadon
    {Ω : Type*} [TopologicalSpace Ω] [CompactSpace Ω]
    [MeasurableSpace Ω] [BorelSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    (μ : MeasureTheory.Measure Ω) Set.univ < ⊤ := by
  have h_univ : (μ : MeasureTheory.Measure Ω) Set.univ = 1 := by
    -- Use the property of probability measures that the measure of the entire space is 1.
    have h : (μ : MeasureTheory.Measure Ω) Set.univ = 1 := by
      -- The coercion from ProbabilityMeasure to Measure is μ.val, and μ.val Set.univ = 1 by definition.
      simpa [MeasureTheory.ProbabilityMeasure] using μ.prop
    exact h
  
  have h_lt : (μ : MeasureTheory.Measure Ω) Set.univ < ⊤ := by
    rw [h_univ]
    -- In the extended non-negative real numbers, 1 is less than ⊤.
    norm_num
    <;> simp_all [lt_top_iff_ne_top]
    <;> norm_num
    <;> aesop
  
  exact h_lt