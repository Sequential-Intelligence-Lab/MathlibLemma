import Mathlib

lemma lp.memℓp_of_norm_le {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    {f : ∀ i, E i} {C : ℝ}
    (hC : 0 ≤ C) (hf : ∀ s : Finset α, ∑ i ∈ s, ‖f i‖ ^ p.toReal ≤ C) :
    Memℓp f p := by
  sorry
