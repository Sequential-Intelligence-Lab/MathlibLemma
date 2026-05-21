import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma vecMul_linear [Semiring α] [Fintype m]
    (A : Matrix m n α) :
    IsLinearMap α (fun v : m → α => Matrix.vecMul v A) := by
  have h_add : ∀ (v w : m → α), Matrix.vecMul (v + w) A = Matrix.vecMul v A + Matrix.vecMul w A := by
    intro v w
    ext i
    simp [Matrix.vecMul, Pi.add_apply, Finset.sum_add_distrib]
    <;>
    simp_all [add_mul]
    <;>
    rw [Finset.sum_add_distrib]
    <;>
    simp [add_mul]
  
  have h_smul : ∀ (c : α) (v : m → α), Matrix.vecMul (c • v) A = c • Matrix.vecMul v A := by
    intro c v
    ext i
    simp [Matrix.vecMul, Pi.smul_apply, Finset.mul_sum]
    <;>
    simp_all [mul_assoc, mul_comm, mul_left_comm]
    <;>
    rw [Finset.sum_congr rfl (fun j _ => by ring)]
    <;>
    simp [mul_assoc, mul_comm, mul_left_comm]
    <;>
    ring
  
  refine' ⟨h_add, h_smul⟩
