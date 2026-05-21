import Mathlib

lemma lp.tsum_rpow_le_norm_rpow {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    (hp : 0 < p.toReal) (f : lp E p) :
    ∑' i, ‖f i‖ ^ p.toReal ≤ ‖f‖ ^ p.toReal := by
  sorry
