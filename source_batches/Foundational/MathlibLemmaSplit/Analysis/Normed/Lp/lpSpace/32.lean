import Mathlib

lemma lp.norm_rpow_le_tsum {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    (hp : 0 < p.toReal) (f : lp E p) :
    ‖f‖ ^ p.toReal ≤ ∑' i, ‖f i‖ ^ p.toReal := by
  sorry
