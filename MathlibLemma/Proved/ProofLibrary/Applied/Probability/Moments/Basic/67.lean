import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/-! ### Brainstormed lemmas about `moment` -/
lemma cgf_const_prob
    {Ω : Type*} {m : MeasurableSpace Ω}
    (μ : MeasureTheory.Measure Ω)
    [MeasureTheory.IsProbabilityMeasure μ]
    (c t : ℝ) :
    ProbabilityTheory.cgf (fun _ : Ω ↦ c) μ t = t * c := by
  simp [ProbabilityTheory.cgf, ProbabilityTheory.mgf, 
        MeasureTheory.integral_const, 
        MeasureTheory.measure_univ, 
        MeasureTheory.IsProbabilityMeasure]
  all_goals try ring_nf
  all_goals try field_simp
  all_goals try linarith
