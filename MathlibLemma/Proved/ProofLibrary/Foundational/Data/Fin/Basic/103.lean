import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.cast_mono {m n : ℕ} (h : m ≤ n) :
    (Fin.castLE h : Fin m → Fin n) = fun i => ⟨i.val, Nat.lt_of_lt_of_le i.isLt h⟩ := by
  have h_main : (Fin.castLE h : Fin m → Fin n) = fun i => ⟨i.val, Nat.lt_of_lt_of_le i.isLt h⟩ := by
    funext i
    cases i with
    | mk val isLt =>
      simp [Fin.castLE, isLt]
      <;>
      rfl
  exact h_main
