import Mathlib

lemma Fintype.card_fun_fin {n : ℕ} (β : Type*) [Fintype β] :
    Fintype.card (Fin n → β) = (Fintype.card β)^n := by
  classical
  simpa [Fintype.card_fin] using
    (Fintype.card_fun (Fin n) β)
