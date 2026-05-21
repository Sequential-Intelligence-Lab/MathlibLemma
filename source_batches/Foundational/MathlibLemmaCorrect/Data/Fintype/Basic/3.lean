import Mathlib

lemma Finset.univ_fin_eq_filter_lt (n : ℕ) :
    (Finset.univ : Finset (Fin n)) =
      ((Finset.range n).attach).map ⟨fun i => ⟨i, by
        have := (Fin.isLt i); exact this⟩, by
        intro x y h; cases x; cases y; cases h; simp⟩ := by
  sorry
