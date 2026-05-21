import Mathlib

lemma lp.summable_mul_of_lp
    {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)]
    {p q : ℝ≥0∞} (hpq : p.toReal.HolderConjugate q.toReal)
    (f : lp E p) (g : lp E q) :
    Summable fun i => ‖f i‖ * ‖g i‖ := by
  sorry
