import Mathlib

lemma Multiset.map_univ_val_surjective {α β} [Fintype α] [Fintype β]
    (f : α → β) (hf : Function.Surjective f) :
    (Finset.univ : Finset β).val ⊆
      Multiset.map f (Finset.univ : Finset α).val := by
  intro b hb
  rcases hf b with ⟨a, rfl⟩
  exact Multiset.mem_map.mpr ⟨a, by simpa using (show a ∈ (Finset.univ : Finset α) from Finset.mem_univ a), rfl⟩
