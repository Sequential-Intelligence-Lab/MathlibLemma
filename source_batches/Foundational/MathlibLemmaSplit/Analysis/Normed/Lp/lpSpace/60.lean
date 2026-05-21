import Mathlib

lemma lp.tsum_mul_le
    {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)]
    {p q : ℝ≥0∞} (hpq : p.toReal.HolderConjugate q.toReal)
    (f : lp E p) (g : lp E q) :
    ∑' i, ‖f i‖ * ‖g i‖ ≤ ‖f‖ * ‖g‖ := by
  sorry
