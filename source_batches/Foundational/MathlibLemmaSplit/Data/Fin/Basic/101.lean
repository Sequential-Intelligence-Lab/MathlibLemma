import Mathlib

lemma Fin.cast_mk {n m : ℕ} (h : n = m) (k : ℕ) (hk : k < n) :
    Fin.cast h ⟨k, hk⟩ = ⟨k, by simpa [h] using hk⟩ := by
  sorry
