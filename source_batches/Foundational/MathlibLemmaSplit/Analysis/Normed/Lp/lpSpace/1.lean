import Mathlib

lemma Memℓp_congr {α : Type*} {E : α → Type*} [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} {f g : ∀ i, E i} (hfg : ∀ i, f i = g i) :
    Memℓp f p ↔ Memℓp g p := by
  sorry
