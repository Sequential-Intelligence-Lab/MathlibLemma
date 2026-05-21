import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma toLeft_empty {α} :
    (∅ : Finset (α ⊕ PUnit)).toLeft = (∅ : Finset α) := by
  -- Use the definition of equality for Finsets, which states that two Finsets are equal if they have the same elements.
  apply Finset.ext
  -- Introduce a variable `x` of type `α` to show that `x` is in `toLeft(∅)` if and only if `x` is in `∅`.
  intro x
  -- Simplify the goal using the fact that `toLeft(∅)` is an empty Finset.
  simp [Finset.toLeft]
  -- The goal now is to show that `x` is in `∅` if and only if `x` is in `∅`, which is trivially true.
  <;> simp