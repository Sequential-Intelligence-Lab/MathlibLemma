import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma diagonal_congr [Zero α] [DecidableEq n] {d₁ d₂ : n → α}
    (h : ∀ i, d₁ i = d₂ i) : Matrix.diagonal d₁ = Matrix.diagonal d₂ := by 
  funext i j
  simp [Matrix.diagonal]
  all_goals
    split_ifs with h_eq
    · -- Case where i = j
      have h1 : d₁ i = d₂ i := h i
      simp_all [h1]
    all_goals try simp_all
