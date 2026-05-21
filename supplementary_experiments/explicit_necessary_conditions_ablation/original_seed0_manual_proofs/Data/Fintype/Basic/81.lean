import Mathlib

lemma Finset.card_univ_pi {ι : Type*} [Fintype ι]
    (α : ι → Type*) [∀ i, Fintype (α i)]
    [DecidableEq ι] [∀ i, DecidableEq (α i)] :
    (Finset.univ : Finset (∀ i, α i)).card =
      ∏ i, (Finset.univ : Finset (α i)).card := by
  let _ : Fintype (∀ i, α i) := by infer_instance
  simpa [Nat.card_eq_fintype_card, Finset.card_univ] using (Nat.card_pi (β := α))
