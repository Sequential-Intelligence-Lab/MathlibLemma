import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.log_injOn_Icc (a b : ℝ) (ha : 0 < a) (hab : a ≤ b) :
    Set.InjOn Real.log (Set.Icc a b) := by
  intro x hx y hy h_eq
  have h1 : a ≤ x := by
    have h2 : x ∈ Set.Icc a b := hx
    exact h2.1
  have h2 : x ≤ b := by
    have h3 : x ∈ Set.Icc a b := hx
    exact h3.2
  have h3 : a ≤ y := by
    have h4 : y ∈ Set.Icc a b := hy
    exact h4.1
  have h4 : y ≤ b := by
    have h5 : y ∈ Set.Icc a b := hy
    exact h5.2
  have hx_pos : 0 < x := by linarith
  have hy_pos : 0 < y := by linarith
  have h5 : x = y := by
    by_cases h6 : x < y
    · -- Assume x < y
      have h7 : Real.log x < Real.log y := by
        apply Real.log_lt_log
        all_goals linarith
      linarith [h_eq, h7]
    · -- Case where x ≥ y
      by_cases h8 : y < x
      · -- Assume y < x
        have h9 : Real.log y < Real.log x := by
          apply Real.log_lt_log
          all_goals linarith
        linarith [h_eq, h9]
      · -- Case where y ≥ x and x ≥ y
        have h10 : x ≥ y := by linarith
        have h11 : y ≥ x := by linarith
        have h12 : x = y := by linarith
        exact h12
  exact h5