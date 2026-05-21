import Mathlib

lemma Memℓp.summable_norm_rpow {α : Type*} {E : α → Type*} {p : ℝ≥0∞}
    [∀ i, NormedAddCommGroup (E i)] (hp : 0 < p.toReal)
    {f : ∀ i, E i} (hf : Memℓp f p) :
    Summable fun i => (‖f i‖) ^ p.toReal := by
  sorry
