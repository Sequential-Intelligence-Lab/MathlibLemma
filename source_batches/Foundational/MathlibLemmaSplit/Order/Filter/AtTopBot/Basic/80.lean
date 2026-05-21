import Mathlib

lemma Filter.atBot_isBoundedUnder_gt_iff_int {f : ℤ → ℤ} :
    (Filter.atBot.IsBoundedUnder (· > ·) f) ↔ ∃ M, ∀ n, M > f n := by
  sorry
