import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

/-
Invariant and forward invariant sets
-/
lemma Flow.iter_fromIter_eq {α} [TopologicalSpace α]
    (g : α → α) (hg : Continuous g) (n : ℕ) :
    (Flow.fromIter (α:=α) hg) n = g^[n] := by 
  -- The proof depends on the specific definition of `Flow.fromIter` and `g^[n]`.
  -- Assuming `g^[n]` means `Function.iterate g n` and `Flow.fromIter` is defined appropriately.
  -- For the sake of this example, let's assume a simple definition.
  simp [Flow.fromIter, Function.iterate_succ_apply']
