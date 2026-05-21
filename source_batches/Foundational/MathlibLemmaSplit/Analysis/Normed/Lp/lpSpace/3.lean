import Mathlib

lemma Memℓp_of_sub_mem {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞}
    {f g : ∀ i, E i} (h : Memℓp (f - g) p) (hg : Memℓp g p) :
    Memℓp f p := by
  sorry
