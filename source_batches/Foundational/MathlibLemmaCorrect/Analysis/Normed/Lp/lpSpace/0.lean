import Mathlib

lemma Memℓp_iff {α : Type*} {E : α → Type*} [∀ i, NormedAddCommGroup (E i)]
    (f : ∀ i, E i) (p : ℝ≥0∞) :
    Memℓp f p ↔
      (p = 0 ∧ Set.Finite { i | f i ≠ 0 }) ∨
      (p = ∞ ∧ BddAbove (Set.range fun i => ‖f i‖)) ∨
      (0 < p.toReal ∧ Summable (fun i => ‖f i‖ ^ p.toReal)) := by
  sorry
