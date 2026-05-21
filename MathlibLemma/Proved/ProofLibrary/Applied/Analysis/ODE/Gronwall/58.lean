import Mathlib

lemma gronwallBound_add_bound
    {δ K ε x : ℝ} :
    gronwallBound δ K ε x ≤ gronwallBound δ K 0 x + gronwallBound 0 K ε x := by
  -- Split on whether K = 0
  by_cases hK : K = 0
  · -- Case K = 0: use the "if" branch for K = 0
    simp [gronwallBound, hK]  -- everything simplifies to ε + δ * x on both sides
  · -- Case K ≠ 0: use the "else" branch
    have hK' : ¬ K = 0 := hK
    -- Expand all gronwallBound terms in the nonzero K branch
    simp [gronwallBound, hK', add_comm, add_left_comm, add_assoc]
