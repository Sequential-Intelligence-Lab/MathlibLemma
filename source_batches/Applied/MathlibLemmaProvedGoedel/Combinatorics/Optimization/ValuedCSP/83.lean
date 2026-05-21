import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sum_rows_eq_sum_cols
    [AddCommMonoid β] {m n : ℕ} (f : Fin m → Fin n → β) :
    (Finset.univ : Finset (Fin m)).sum
        (fun i => (Finset.univ : Finset (Fin n)).sum (fun j => f i j)) =
    (Finset.univ : Finset (Fin n)).sum
        (fun j => (Finset.univ : Finset (Fin m)).sum (fun i => f i j)) := by
  rw [Finset.sum_comm]
  <;>
  simp_all [Finset.sum_comm]
  <;>
  rfl