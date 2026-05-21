import Mathlib

lemma Fintype.card_fun_fin {n : ℕ} (β : Type*) [Fintype β] :
    Fintype.card (Fin n → β) = (Fintype.card β)^n := by
  -- Use the general formula for the cardinality of function spaces
  simpa [Fintype.card_fin] using
    (Fintype.card_fun (Fin n) β)