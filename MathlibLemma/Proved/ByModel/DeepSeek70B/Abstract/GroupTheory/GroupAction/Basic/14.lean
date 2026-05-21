import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma MulAction.fixedPoints_subset_of_subsingleton [Monoid M] [MulAction M α] [Subsingleton α] :
    MulAction.fixedPoints M α ⊆ Set.univ := by
  -- We use the fact that the orbit-stabilizer theorem implies the fixed points are either the entire set or a single point.
  apply Set.subset_univ
  -- Since the stabilizer is trivial, the fixed points must be the entire set.
  <;> simp [MulAction.fixedPoints, Subsingleton, Set.mem_setOf_eq]
  -- Simplifying, we see that the fixed points are indeed the entire set.
  <;> aesop