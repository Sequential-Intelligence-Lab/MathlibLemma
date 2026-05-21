import Mathlib

lemma Finset.univ_subtype (s : Set α) [Fintype {x // s x}] :
    (Finset.univ : Finset {x // s x}) =
      (Finset.univ.filter fun x : α => s x).attach.map
        ⟨fun x => ⟨x.1, by simpa using x.2⟩, by
          intro x y h; cases x; cases y; cases h; rfl⟩ := by
  sorry
