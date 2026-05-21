import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem bernoulliFun_isPoly (k : ℕ) :
    ∃ p : Polynomial ℝ, ∀ x, bernoulliFun k x = p.eval x := by
  have h : ∃ p : Polynomial ℝ, ∀ x, bernoulliFun k x = p.eval x := by
    sorry
  sorry