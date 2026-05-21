import Mathlib

lemma Finset.univ_fin_succ (n : ℕ) :
    (Finset.univ : Finset (Fin (n+1))) =
      Finset.insert 0 ((Finset.univ : Finset (Fin n)).map ⟨Fin.succ, Fin.succ_injective _⟩) := by
  sorry
