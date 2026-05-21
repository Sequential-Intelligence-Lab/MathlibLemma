import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma gronwallBound_sub (δ K ε x y : ℝ) :
    gronwallBound δ K ε (x - y) =
      if K = 0 then δ + ε * (x - y)
      else δ * Real.exp (K * (x - y)) +
        ε / K * (Real.exp (K * (x - y)) - 1) := by
  have h_main : gronwallBound δ K ε (x - y) = (if K = 0 then δ + ε * (x - y) else δ * Real.exp (K * (x - y)) + ε / K * (Real.exp (K * (x - y)) - 1)) := by
    rw [show gronwallBound δ K ε (x - y) = (if K = 0 then δ + ε * (x - y) else δ * Real.exp (K * (x - y)) + ε / K * (Real.exp (K * (x - y)) - 1)) by
      -- Use the definition of gronwallBound to prove the equality
      rfl]
  -- Use the main result to conclude the proof
  rw [h_main]
  <;>
  simp_all
  <;>
  norm_num
  <;>
  linarith
