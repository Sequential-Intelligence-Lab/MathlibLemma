import Mathlib

lemma lp.summable_norm_rpow {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (hp : 0 < p.toReal) (f : lp E p) :
    Summable fun i => ‖f i‖ ^ p.toReal := by
  sorry
