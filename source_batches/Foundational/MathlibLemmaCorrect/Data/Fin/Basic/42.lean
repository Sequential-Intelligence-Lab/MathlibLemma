import Mathlib

lemma Fin.exists_eq_val {n : ℕ} (i : Fin n) : ∃ k : ℕ, k < n ∧ i = ⟨k, ‹k < n›⟩ := by
  sorry
