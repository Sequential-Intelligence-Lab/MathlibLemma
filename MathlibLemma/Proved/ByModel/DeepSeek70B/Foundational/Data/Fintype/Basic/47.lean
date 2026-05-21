import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.univ_filter_true {α : Type*} [Fintype α] :
    (Finset.univ.filter fun _ : α => True) = Finset.univ := by
  -- Use the extensionality principle to show that the filtered set equals the universal set.
  apply Finset.ext
  -- Introduce an arbitrary element `x` of type `α`.
  intro x
  -- Simplify the membership condition in the filtered set.
  -- Since the predicate is always true, the membership condition simplifies to `True`.
  simp [Finset.mem_filter, Finset.mem_univ]
  -- The `simp` tactic simplifies the goal to `True`, confirming that `x` is in both sets.
  <;> tauto