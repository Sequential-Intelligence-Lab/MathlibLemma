import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Kernel.deterministic_apply_dirac {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {f : α → β} (hf : Measurable f) (a : α) :
    (ProbabilityTheory.Kernel.deterministic f hf a)
      = MeasureTheory.Measure.dirac (f a) := by
  -- Unfold the definition of the deterministic kernel to see the Dirac measure directly.
  unfold ProbabilityTheory.Kernel.deterministic
  -- Use the fact that the Dirac measure is defined as the pushforward of the Dirac measure at a.
  congr 1
  -- Apply the measurable function property to show the equality of measures.
  <;> apply hf
  -- Simplify the expression using the properties of the Dirac measure.
  <;> simp