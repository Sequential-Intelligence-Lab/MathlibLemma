import Mathlib

lemma lp.memℓp_iff_summable_rpow {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (hp : 0 < p.toReal) {f : ∀ i, E i} :
    Memℓp f p ↔ Summable (fun i => ‖f i‖ ^ p.toReal) := by
  sorry
