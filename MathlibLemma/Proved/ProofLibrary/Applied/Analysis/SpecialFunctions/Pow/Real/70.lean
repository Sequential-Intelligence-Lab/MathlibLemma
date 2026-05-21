import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Real.rpow_mem_Icc {x : ℝ} (hx : 0 ≤ x) (y : ℝ) :
    x ^ y ∈ Set.Icc 0 (max 1 (x ^ y)) := by
  have h1 : 0 ≤ x ^ y := by
    apply Real.rpow_nonneg
    all_goals linarith
  have h2 : x ^ y ≤ max 1 (x ^ y) := by
    cases max_cases 1 (x ^ y) with
    | inl h =>
      have h3 : x ^ y ≤ 1 := by linarith
      have h4 : max 1 (x ^ y) = 1 := by
        apply max_eq_left
        linarith
      rw [h4]
      all_goals linarith
    | inr h =>
      have h3 : x ^ y ≥ 1 := by linarith
      have h4 : max 1 (x ^ y) = x ^ y := by
        apply max_eq_right
        linarith
      rw [h4]
      all_goals linarith
  exact ⟨h1, h2⟩
