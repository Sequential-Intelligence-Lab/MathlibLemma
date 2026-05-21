import Mathlib

lemma Finset.mem_univ_fin {n : ℕ} (i : Fin n) :
    i ∈ (Finset.univ : Finset (Fin n)) := by
  simp
