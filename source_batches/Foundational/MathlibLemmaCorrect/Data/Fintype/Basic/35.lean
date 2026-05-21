import Mathlib

lemma Finset.univ_pi_fin {n : ℕ} (α : Fin n → Type*)
    [∀ i, Fintype (α i)] :
    (Finset.univ : Finset (∀ i, α i)) =
      (Finset.univ : Finset (Fin n)).pi fun i => (Finset.univ : Finset (α i)) := by
  sorry
