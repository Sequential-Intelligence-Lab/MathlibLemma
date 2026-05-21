import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.eq_last_of_val_eq_sub_one {n : ℕ} (i : Fin (n + 1)) (h : i.val = n) : i = Fin.last n := by
  have h₁ : i = ⟨n, by omega⟩ := by
    apply Fin.ext
    <;> simp_all [Fin.val_mk]
    <;> omega
  
  have h₂ : i = Fin.last n := by
    rw [h₁]
    <;> simp [Fin.last]
    <;> rfl
  
  apply h₂
