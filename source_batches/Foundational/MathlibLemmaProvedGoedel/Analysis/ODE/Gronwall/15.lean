import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma gronwallBound_shift (δ K ε a x : ℝ) :
    gronwallBound δ K ε (x - a) =
      if K = 0 then δ + ε * (x - a)
      else δ * Real.exp (K * (x - a)) +
        ε / K * (Real.exp (K * (x - a)) - 1) := by
  have h_main : gronwallBound δ K ε (x - a) = (if K = 0 then δ + ε * (x - a) else δ * Real.exp (K * (x - a)) + ε / K * (Real.exp (K * (x - a)) - 1)) := by
    -- Use the definition of gronwallBound to directly get the result
    simp [gronwallBound]
    <;>
    (try ring_nf) <;>
    (try field_simp) <;>
    (try norm_num) <;>
    (try linarith) <;>
    (try simp_all) <;>
    (try ring_nf at *) <;>
    (try field_simp at *) <;>
    (try norm_num at *) <;>
    (try linarith)
  
  -- The main goal follows directly from the have statement
  rw [h_main]