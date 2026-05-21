import Mathlib

lemma lp.isometry_single' {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    [Fact (1 ≤ (p : ℝ≥0∞))] (p : ℝ≥0∞) (i : α) :
    Isometry (lp.single p i : E i → lp E p) := by
  sorry
