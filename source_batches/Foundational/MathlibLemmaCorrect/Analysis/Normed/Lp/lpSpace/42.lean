import Mathlib

lemma lp.norm_single_le {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)] [NormedRing ℝ]
    [∀ i, Module ℝ (E i)] [∀ i, IsBoundedSMul ℝ (E i)]
    {p : ℝ≥0∞} (i : α) (x : E i) :
    ‖lp.single p i x‖ ≤ ‖x‖ := by
  sorry
