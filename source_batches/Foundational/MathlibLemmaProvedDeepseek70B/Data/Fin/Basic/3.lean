import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.val_inj_iff {n : ℕ} {i j : Fin n} : (i : ℕ) = j ↔ i = j := by
  -- Construct the equivalence by proving both directions.
  constructor <;> intro h
  -- Forward direction: If val i = val j, then i = j.
  -- Since val is injective, we can use the fact that val i = val j implies i = j.
  <;> simp_all [Fin.ext_iff]
  -- Reverse direction: If i = j, then val i = val j.
  -- This direction is straightforward as equality is preserved under the application of functions.
  <;> simp_all [Fin.ext_iff]
  <;> linarith