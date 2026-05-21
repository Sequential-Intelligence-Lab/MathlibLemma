import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma ProbabilityTheory.Kernel.ofFunOfCountable_apply
    {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    [Countable α] [MeasurableSingletonClass α]
    (f : α → MeasureTheory.Measure β) (a : α) :
    ProbabilityTheory.Kernel.ofFunOfCountable f a = f a := by
  have h_main : ProbabilityTheory.Kernel.ofFunOfCountable f a = f a := by
    simp [ProbabilityTheory.Kernel.ofFunOfCountable]
    <;>
    aesop
  exact h_main
