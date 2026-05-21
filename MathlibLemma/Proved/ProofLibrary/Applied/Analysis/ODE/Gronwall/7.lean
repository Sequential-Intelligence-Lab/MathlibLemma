import Mathlib

lemma gronwallBound_le_of_nonneg_δ {δ K ε x : ℝ} (hδ : 0 ≤ δ) :
    gronwallBound δ K ε x ≤ gronwallBound (max δ 0) K ε x := by
  -- Since 0 ≤ δ, we have max δ 0 = δ
  -- so the right-hand side is definitionally equal to the left-hand side
  simpa [max_eq_left hδ] using (le_rfl : gronwallBound δ K ε x ≤ gronwallBound δ K ε x)
