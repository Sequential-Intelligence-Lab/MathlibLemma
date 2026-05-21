import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma SuccDiffBounded.succDiff_nonneg {C : ℕ} {u : ℕ → ℕ}
    (h : SuccDiffBounded C u) (hu : Monotone u) :
    ∀ n, u (n + 1) - u n ≠ 0 → 0 < u (n + 1) - u n := by
  intro n hne
  have h1 : u n ≤ u (n + 1) := by
    apply hu
    all_goals omega
  have h4 : u (n + 1) > u n := by
    by_contra h3
    push_neg at h3
    have h5 : u (n + 1) = u n := by
      omega
    have h6 : u (n + 1) - u n = 0 := by
      omega
    tauto
  have h7 : 0 < u (n + 1) - u n := by
    have h8 : u (n + 1) > u n := h4
    have h10 : u (n + 1) - u n ≥ 1 := by
      omega
    omega
  exact h7