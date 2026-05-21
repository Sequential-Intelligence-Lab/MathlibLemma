import Mathlib

lemma fresh_Finset_univ_pi_fin {n : ℕ} (α : Fin n → Type*)
    [∀ i, Fintype (α i)] :
    (Finset.univ : Finset (∀ i, α i)) =
      (Finset.univ : Finset (∀ _ : Fin n, α _)) := by
  sorry