import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma toLeft_image_sumComm_eq_toRight {α β}
    [DecidableEq (α ⊕ β)] [DecidableEq (β ⊕ α)]
    (u : Finset (α ⊕ β)) :
    (u.image (Equiv.sumComm _ _)).toLeft = u.toRight := by
  -- Apply the symmetry property of equality to show that the left-hand side equals the right-hand side.
  apply Eq.symm
  -- Extend the equality to each element of the finite set.
  ext
  -- Simplify the expression using the properties of the sum commutativity equivalence and the toLeft and toRight functions.
  simp [Equiv.sumComm, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
  -- Use the Aesop tactic to automatically solve the remaining goals.
  <;> aesop