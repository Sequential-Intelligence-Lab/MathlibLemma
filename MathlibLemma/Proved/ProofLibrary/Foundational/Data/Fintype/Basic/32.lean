import Mathlib

open scoped BigOperators

lemma Fintype.card_pi_fin {n : ℕ} (α : Fin n → Type*)
    [∀ i, Fintype (α i)] :
    Fintype.card (∀ i, α i) = ∏ i, Fintype.card (α i) := by
  classical
  -- This is exactly `Fintype.card_pi` specialized to the index type `Fin n`
  simpa using (Fintype.card_pi (α := α))
