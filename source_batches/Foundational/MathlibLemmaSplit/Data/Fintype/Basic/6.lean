import Mathlib

lemma Fin.cast_mk {n : ℕ} {i : ℕ} (h : i < n) :
    Fin.castLT (f := fun k => k) ⟨i, h⟩ (by simpa) = ⟨i, h⟩ := by
  sorry
