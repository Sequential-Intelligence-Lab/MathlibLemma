import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma summable_nat_rpow_iff {p : ℝ} :
    Summable (fun n : ℕ => (n : ℝ) ^ p) ↔ p < -1 := by
  have h_main : Summable (fun n : ℕ => (n : ℝ) ^ p) ↔ p < -1 := by
    have h₁ : Summable (fun n : ℕ => (n : ℝ) ^ p) ↔ p < -1 := by
      -- Use the known result from mathlib that the p-series converges if and only if p < -1
      simpa [Real.rpow_neg_one] using
        (summable_nat_rpow_iff p)
    exact h₁
  exact h_main