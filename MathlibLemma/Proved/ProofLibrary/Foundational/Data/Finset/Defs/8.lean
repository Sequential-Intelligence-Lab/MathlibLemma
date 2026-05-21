import Mathlib

lemma Finset.ssubset_iff_subset_card {α} [DecidableEq α] {s t : Finset α} :
    s ⊂ t ↔ s ⊆ t ∧ s.card < t.card := by
  constructor
  · intro h
    -- From strict subset, get subset and inequality of cardinals
    have hsub : s ⊆ t := (Finset.ssubset_iff_subset_ne.mp h).1
    have hcard : s.card < t.card := Finset.card_lt_card h
    exact ⟨hsub, hcard⟩
  · intro h
    rcases h with ⟨hsub, hlt⟩
    -- Show s ≠ t from card strictly increasing
    have hne : s ≠ t := by
      intro hEq
      have hc : s.card = t.card := by simpa [hEq]
      exact (ne_of_lt hlt) hc
    -- Rebuild strict subset from subset and inequality of sets
    exact (Finset.ssubset_iff_subset_ne).2 ⟨hsub, hne⟩
