import Mathlib

lemma Memℓp_single_iff {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (i : α) (x : E i) :
    Memℓp (Pi.single i x : ∀ i, E i) p := by
  sorry
