import Mathlib

lemma Filter.NeBot_iff_frequently {α} (f : Filter α) :
    Filter.NeBot f ↔ ∀ s, s ∈ f → ∃ x ∈ s, True := by
  constructor
  · intro hf s hs
    -- Use `hf` as a typeclass instance to access `Filter.nonempty_of_mem`
    haveI : Filter.NeBot f := hf
    have hne : (s : Set α).Nonempty := Filter.nonempty_of_mem (f := f) hs
    rcases hne with ⟨x, hx⟩
    exact ⟨x, hx, trivial⟩
  · intro h
    -- Show `f ≠ ⊥` by contradiction
    refine ⟨?_⟩
    intro hfbot
    have hmem : (∅ : Set α) ∈ f := by simpa [hfbot]
    rcases h (∅ : Set α) hmem with ⟨x, hx, _⟩
    cases hx
