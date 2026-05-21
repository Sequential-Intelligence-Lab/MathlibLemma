import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Kernel.id_deterministic_eq {α : Type*}
    [MeasurableSpace α] :
    (ProbabilityTheory.Kernel.id : ProbabilityTheory.Kernel α α) =
      ProbabilityTheory.Kernel.deterministic id measurable_id := by
  have h_main : (ProbabilityTheory.Kernel.id : ProbabilityTheory.Kernel α α) = ProbabilityTheory.Kernel.deterministic id measurable_id := by
    rw [ProbabilityTheory.Kernel.id]
    <;> rfl
  
  apply h_main
