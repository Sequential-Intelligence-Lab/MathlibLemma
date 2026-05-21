import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma gronwallBound_le_of_nonneg_δ {δ K ε x : ℝ} (hδ : 0 ≤ δ) :
    gronwallBound δ K ε x ≤ gronwallBound (max δ 0) K ε x := by
  have h_max : max δ 0 = δ := by
    rw [max_eq_left hδ]
    <;>
    simp_all
  
  have h_main : gronwallBound δ K ε x ≤ gronwallBound (max δ 0) K ε x := by
    rw [h_max]
    <;>
    (try norm_num)
    <;>
    (try linarith)
    <;>
    (try ring_nf)
    <;>
    (try simp_all [gronwallBound])
    <;>
    (try norm_num)
    <;>
    (try linarith)
    <;>
    (try
      {
        cases' eq_or_ne δ 0 with h h <;>
        simp_all [gronwallBound, h]
        <;>
        norm_num
        <;>
        linarith
      })
  
  exact h_main