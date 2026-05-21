import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Fin.rev_strictMono {n : ℕ} : StrictAnti (@Fin.rev n) := by
  intro i j h
  have h1 : i.val < j.val := h
  have h2 : (Fin.rev j : Fin n).val < (Fin.rev i : Fin n).val := by
    have h12 : (n - j.val - 1 : ℕ) < (n - i.val - 1 : ℕ) := by
      have h14 : i.val < j.val := h1
      have h16 : j.val < n := by
        exact j.isLt
      have h17 : i.val < n := by
        exact i.isLt
      omega
    have h5 : (Fin.rev j : Fin n).val = (n - j.val - 1 : ℕ) := by
      simp [Fin.rev]
      <;> omega
    have h6 : (Fin.rev i : Fin n).val = (n - i.val - 1 : ℕ) := by
      simp [Fin.rev]
      <;> omega
    rw [h5, h6]
    all_goals omega
  have h6 : (Fin.rev j : Fin n) < (Fin.rev i : Fin n) := by
    exact h2
  exact h6