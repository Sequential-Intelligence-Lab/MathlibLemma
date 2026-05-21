import Mathlib

lemma Fintype.card_psigma_prop_left {α : Prop} {β : α → Type*}
    [Decidable α] [∀ a, Fintype (β a)] :
    Fintype.card (PSigma β) =
      if h : α then Fintype.card (β h) else 0 := by
  by_cases h : α
  · let e : PSigma β ≃ β h :=
      ⟨fun x => PSigma.snd x, fun x => ⟨h, x⟩, fun _ => rfl, fun _ => rfl⟩
    simpa [h] using Fintype.card_congr e
  · haveI : IsEmpty (PSigma β) := ⟨fun x => (h x.1).elim⟩
    simp [h]
