import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Kernel.id_deterministic_eq {α : Type*}
    [MeasurableSpace α] :
    (ProbabilityTheory.Kernel.id : ProbabilityTheory.Kernel α α) =
      ProbabilityTheory.Kernel.deterministic id measurable_id := by
  ext x A
  -- For any x in α and any measurable set A in α, we need to show that the probability assigned by the identity kernel and the deterministic kernel are the same.
  simp [ProbabilityTheory.Kernel.id, ProbabilityTheory.Kernel.deterministic]
  -- Simplifying both sides, we see that both kernels assign probability 1 to A if x is in A, and 0 otherwise.
  <;> by_cases hx : x ∈ A <;> simp [hx]
  -- This confirms that the probabilities assigned by both kernels are indeed the same for all x and A.
  <;> rfl