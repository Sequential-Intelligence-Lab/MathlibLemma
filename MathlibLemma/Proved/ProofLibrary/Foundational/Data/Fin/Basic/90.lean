import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.one_add_succ {n : ℕ} (i : Fin n) :
    (1 : ℕ) + i.succ = ((1 : ℕ) + i).succ := by
  simp [Fin.ext_iff, Fin.val_succ, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  <;> cases n <;> simp_all [Fin.ext_iff, Fin.val_succ, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  <;> ring_nf at *
  <;> norm_num at *
  <;> omega
