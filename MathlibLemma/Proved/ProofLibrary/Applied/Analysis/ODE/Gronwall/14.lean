import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma gronwallBound_comp_add (δ K ε a x : ℝ) :
    gronwallBound δ K ε (x + a) =
      if K = 0 then δ + ε * (x + a)
      else δ * Real.exp (K * (x + a)) + ε / K * (Real.exp (K * (x + a)) - 1) := by
  simp [gronwallBound]
  all_goals try { split_ifs <;> try { ring } <;> try { field_simp } }
