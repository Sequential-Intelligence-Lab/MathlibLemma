import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma SuccDiffBounded.succDiff_nonneg {C : ℕ} {u : ℕ → ℕ}
    (h : SuccDiffBounded C u) (hu : Monotone u) :
    ∀ n, u (n + 1) - u n ≠ 0 → 0 < u (n + 1) - u n := by
  intro n h_diff
  have h1 : 0 < u (n + 1) - u n := Nat.pos_of_ne_zero h_diff
  exact Nat.cast_pos.2 h1