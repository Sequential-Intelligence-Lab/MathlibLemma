import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Fin.eq_zero_or_eq_last {n : ℕ} (i : Fin (n + 1)) (h₀ : i ≤ 0) (h₁ : Fin.last n ≤ i) :
    i = 0 ∨ i = Fin.last n := by
  have h2 : i = 0 := by
    simp at h₀ ⊢
    all_goals omega
  left
  exact h2