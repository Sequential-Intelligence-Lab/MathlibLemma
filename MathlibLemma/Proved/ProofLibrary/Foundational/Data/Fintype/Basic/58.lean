import Mathlib

lemma Multiset.map_univ_val_surjective {α β} [Fintype α] [Fintype β]
    (f : α → β) (hf : Function.Surjective f) :
    (Finset.univ : Finset β).val ⊆
      Multiset.map f (Finset.univ : Finset α).val := by
  classical
  -- Unfold multiset subset: ∀ b, b ∈ univ.val → b ∈ map f univ.val
  intro b hb
  -- Use surjectivity to find a preimage a with f a = b
  obtain ⟨a, rfl⟩ := hf b
  -- Show that a is in the multiset corresponding to Finset.univ on α
  have ha : a ∈ (Finset.univ : Finset α).val := by
    -- Coerce Finset.univ to a multiset and use `mem_univ`
    simpa using (Finset.mem_univ a : a ∈ (Finset.univ : Finset α))
  -- Use the membership characterization of `Multiset.map`
  exact Multiset.mem_map.2 ⟨a, ha, rfl⟩
