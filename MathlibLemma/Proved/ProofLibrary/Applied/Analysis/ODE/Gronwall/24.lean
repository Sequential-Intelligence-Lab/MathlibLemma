import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma gronwallBound_add_x (δ K ε x y : ℝ) :
    gronwallBound δ K ε (x + y) =
      if K = 0 then δ + ε * (x + y)
      else δ * Real.exp (K * (x + y)) +
        ε / K * (Real.exp (K * (x + y)) - 1) := by
  have h_main : gronwallBound δ K ε (x + y) = (if K = 0 then δ + ε * (x + y) else δ * Real.exp (K * (x + y)) + ε / K * (Real.exp (K * (x + y)) - 1)) := by
    dsimp only [gronwallBound]
    <;>
    (try
      {
        split_ifs <;>
        simp_all [add_assoc]
        <;>
        ring_nf at * <;>
        norm_num at * <;>
        linarith
      })
    <;>
    (try
      {
        field_simp [add_assoc] at * <;>
        ring_nf at * <;>
        norm_num at * <;>
        linarith
      })
    <;>
    (try
      {
        simp_all [add_assoc]
        <;>
        ring_nf at * <;>
        norm_num at * <;>
        linarith
      })
  -- The main statement is now directly obtained from h_main
  rw [h_main]
