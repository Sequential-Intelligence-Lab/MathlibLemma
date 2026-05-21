import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma dotProduct_one_right [Fintype n] [MulOneClass α] [AddCommMonoid α]
    (v : n → α) :
    v ⬝ᵥ (fun _ => (1 : α)) = ∑ i, v i := by
  have h_main : v ⬝ᵥ (fun _ => (1 : α)) = ∑ i : n, v i := by
    calc
      v ⬝ᵥ (fun _ => (1 : α)) = ∑ i : n, v i * (1 : α) := by
        simp [dotProduct, Pi.one_apply]
      _ = ∑ i : n, v i := by
        apply Finset.sum_congr rfl
        intro i _
        simp [mul_one]
      _ = ∑ i : n, v i := by rfl
  
  simpa using h_main
