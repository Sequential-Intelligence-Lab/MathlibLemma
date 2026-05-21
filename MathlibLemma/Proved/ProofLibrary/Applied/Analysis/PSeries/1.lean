import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Nat.succ_diff_le_add_const (C : ℕ) (u : ℕ → ℕ) (c : ℕ) (n : ℕ) (h : u (n + 1) ≤ u n + C) :
    (fun n : ℕ => u n + c) (n + 1) ≤ (fun n : ℕ => u n + c) n + C := by
  have h1 : (u (n + 1) + c) ≤ (u n + c) + C := by
    omega
  simp [Function.comp_apply] at *
  all_goals omega
