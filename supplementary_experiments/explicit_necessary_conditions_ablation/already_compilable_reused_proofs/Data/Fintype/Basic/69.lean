import Mathlib

lemma Fintype.exists_bijective_iff_card_eq {α β : Type*} [Fintype α] [Fintype β] :
    (∃ f : α → β, Function.Bijective f) ↔ Fintype.card α = Fintype.card β := by
  constructor
  · rintro ⟨f, hf⟩
    exact Fintype.card_congr (Equiv.ofBijective f hf)
  · intro h
    rcases Fintype.card_eq.mp h with ⟨e⟩
    exact ⟨e, e.bijective⟩
