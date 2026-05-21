import Mathlib

lemma lp.hasSum_mul_le
    {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)]
    {p q : ℝ≥0∞} (hpq : p.toReal.HolderConjugate q.toReal)
    (f : lp E p) (g : lp E q) :
    HasSum (fun i => ‖f i‖ * ‖g i‖) (∑' i, ‖f i‖ * ‖g i‖) := by
  sorry
