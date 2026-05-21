import Mathlib

lemma Finset.ssubset_iff_exists_insert_subset {α} [DecidableEq α] {s t : Finset α} :
    s ⊂ t ↔ ∃ a ∈ t, s ⊆ t.erase a := by
  classical
  constructor
  · intro h
    -- h : s ⊂ t, so h.1 : s ⊆ t and h.2 : ¬ t ⊆ s
    have hsub : s ⊆ t := h.1
    have hnot : ¬ t ⊆ s := h.2
    -- From ¬ t ⊆ s, get an element a ∈ t with a ∉ s
    obtain ⟨a, ha_t, ha_not_s⟩ := Finset.not_subset.1 hnot
    refine ⟨a, ha_t, ?_⟩
    -- Show s ⊆ t.erase a
    intro x hx_s
    have hx_t : x ∈ t := hsub hx_s
    by_cases hxa : x = a
    · subst hxa
      -- Then a ∈ s, contradicting ha_not_s
      exact (ha_not_s hx_s).elim
    · -- x ≠ a and x ∈ t, so x ∈ t.erase a
      exact Finset.mem_erase.mpr ⟨hxa, hx_t⟩
  · rintro ⟨a, ha_t, hsub⟩
    -- hsub : s ⊆ t.erase a
    -- First show s ⊆ t
    have hsub_t : s ⊆ t := by
      intro x hx_s
      have hx_erase : x ∈ t.erase a := hsub hx_s
      exact Finset.mem_of_subset (Finset.erase_subset _ _) hx_erase
    -- Now show ¬ t ⊆ s
    refine ⟨hsub_t, ?_⟩
    intro hts
    -- From t ⊆ s, we get a ∈ s
    have has : a ∈ s := hts ha_t
    -- Then a ∈ t.erase a via hsub, contradiction
    have : a ∈ t.erase a := hsub has
    exact Finset.not_mem_erase a t this
