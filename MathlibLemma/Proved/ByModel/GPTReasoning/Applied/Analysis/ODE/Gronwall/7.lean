import Mathlib

lemma gronwallBound_le_of_nonneg_δ {δ K ε x : ℝ} (hδ : 0 ≤ δ) :
    gronwallBound δ K ε x ≤ gronwallBound (max δ 0) K ε x := by
  -- Since δ ≥ 0, we have max δ 0 = δ
  have hmax : max δ 0 = δ := max_eq_left hδ
  -- Rewrite the right-hand side and conclude by reflexivity
  simpa [hmax] using (le_rfl : gronwallBound δ K ε x ≤ gronwallBound δ K ε x)