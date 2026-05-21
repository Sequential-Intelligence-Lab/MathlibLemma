import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma dotProduct_one_left [Fintype n] [MulOneClass α] [AddCommMonoid α]
    (v : n → α) :
    (fun _ => (1 : α)) ⬝ᵥ v = ∑ i, v i := by
  have h_main : (fun _ => (1 : α)) ⬝ᵥ v = ∑ i : n, v i := by
    calc
      (fun _ => (1 : α)) ⬝ᵥ v = ∑ i : n, (1 : α) * v i := by
        simp [dotProduct]
        <;>
        rfl
      _ = ∑ i : n, v i := by
        apply Finset.sum_congr rfl
        intro i _
        simp [one_mul]
  
  simpa using h_main
