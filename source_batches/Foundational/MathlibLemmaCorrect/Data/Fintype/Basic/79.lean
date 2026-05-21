import Mathlib

lemma Finset.univ_sigma_univ {α : Type*} [Fintype α]
    (β : α → Type*) [∀ a, Fintype (β a)] :
    (Finset.univ : Finset (Sigma β)) =
      (Finset.univ : Finset α).bind
        (fun a => (Finset.univ : Finset (β a)).map
          ⟨fun b => ⟨a, b⟩, by intro x y h; cases x; cases y; cases h; rfl⟩) := by
  sorry
