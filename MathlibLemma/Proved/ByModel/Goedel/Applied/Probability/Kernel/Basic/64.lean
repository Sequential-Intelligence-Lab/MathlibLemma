import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma ProbabilityTheory.Kernel.boolKernel_apply_false
    {α : Type*}
    [MeasurableSpace α]
    {μ ν : MeasureTheory.Measure α} :
    ProbabilityTheory.Kernel.boolKernel μ ν false = μ := by
  have h_main : ProbabilityTheory.Kernel.boolKernel μ ν false = μ := by
    simp [ProbabilityTheory.Kernel.boolKernel]
    <;> simp_all (config := {decide := true})
  
  apply h_main