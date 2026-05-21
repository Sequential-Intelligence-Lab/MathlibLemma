import Mathlib

lemma gronwallBound_comp_add (δ K ε a x : ℝ) :
    gronwallBound δ K ε (x + a) =
      if K = 0 then δ + ε * (x + a)
      else δ * exp (K * (x + a)) + ε / K * (exp (K * (x + a)) - 1) := by
  unfold gronwallBound; split_ifs <;> simp [*]
