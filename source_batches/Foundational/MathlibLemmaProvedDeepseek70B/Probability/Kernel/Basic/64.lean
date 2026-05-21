import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma ProbabilityTheory.Kernel.boolKernel_apply_false
    {α : Type*}
    [MeasurableSpace α]
    {μ ν : MeasureTheory.Measure α} :
    ProbabilityTheory.Kernel.boolKernel μ ν false = μ := by
  -- Simplify the expression using the definition of `boolKernel`
  simp [ProbabilityTheory.Kernel.boolKernel]
  -- Since `boolKernel μ ν false` is defined to be `μ`, the equality holds by definition.
  <;> rfl