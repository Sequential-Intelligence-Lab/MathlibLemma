import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.one_add_succ {n : ℕ} (i : Fin n) :
    (1 : ℕ) + i.succ = ((1 : ℕ) + i).succ := by
  -- Simplify the expression using the definition of `succ` and the associativity of addition.
  simp [Fin.succ, Nat.add_assoc]
  -- The `simp` tactic will automatically apply the necessary lemmas to show that both sides are equal.
  <;> rfl