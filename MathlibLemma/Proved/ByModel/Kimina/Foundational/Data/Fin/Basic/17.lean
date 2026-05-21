import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Fin.pred_val {n : ℕ} {i : Fin (n + 1)} (h : i ≠ 0) : i.pred h = ⟨i.val - 1, by
  have h1 : i.val > 0 := by
    by_contra h'
    push_neg at h'
    have h2 : i.val = 0 := by omega
    have h3 : i = 0 := by
      simp [Fin.ext_iff, h2]
    tauto
  have h4 : i.val < n + 1 := i.isLt
  have h7 : i.val - 1 < n := by
    have hn : n > 0 := by
      by_contra h'
      push_neg at h'
      have hn0 : n = 0 := by omega
      have h9 : i.val < (n + 1 : ℕ) := i.isLt
      simp [hn0] at h9
      have h10 : i.val = 0 := by omega
      have h11 : i.val > 0 := h1
      omega
    have h6 : i.val ≤ n := by
      omega
    have h12 : i.val - 1 < n := by
      have h13 : i.val ≤ n := h6
      have h14 : i.val - 1 ≤ n - 1 := by
        omega
      have hn2 : n - 1 < n := by
        omega
      omega
    exact h12
  exact h7
⟩ := by
  have h1 : i.val > 0 := by
    by_contra h'
    push_neg at h'
    have h2 : i.val = 0 := by omega
    have h3 : i = 0 := by
      simp [Fin.ext_iff, h2]
    tauto
  simp [Fin.ext_iff]
  all_goals try { omega }