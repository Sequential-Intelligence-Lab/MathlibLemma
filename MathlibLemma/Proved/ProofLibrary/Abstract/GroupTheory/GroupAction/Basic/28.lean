import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem lemma_mul_action_orbit_prod_nonempty_iff
    [Monoid M] [MulAction M α] [MulAction M β] {x : α × β} :
    (MulAction.orbit M x).Nonempty ↔
      (MulAction.orbit M x.1).Nonempty ∧ (MulAction.orbit M x.2).Nonempty := by
  have h1 : (MulAction.orbit M x).Nonempty := by
    refine' Set.nonempty_of_mem (show x ∈ MulAction.orbit M x by
      simp [MulAction.mem_orbit, one_smul]
    )
  have h2 : (MulAction.orbit M x.1).Nonempty := by
    refine' Set.nonempty_of_mem (show x.1 ∈ MulAction.orbit M x.1 by
      simp [MulAction.mem_orbit, one_smul]
    )
  have h3 : (MulAction.orbit M x.2).Nonempty := by
    refine' Set.nonempty_of_mem (show x.2 ∈ MulAction.orbit M x.2 by
      simp [MulAction.mem_orbit, one_smul]
    )
  simp only [h1, h2, h3, iff_true, and_true]
