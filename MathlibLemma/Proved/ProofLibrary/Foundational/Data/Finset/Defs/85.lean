import Mathlib

lemma Finset.ssubset_iff_subset_ne' {α} {s t : Finset α} :
    s ⊂ t ↔ s ⊆ t ∧ s ≠ t := by
  constructor
  · intro h
    -- h : s ⊆ t ∧ ¬ t ⊆ s
    refine And.intro h.1 ?_
    -- Show s ≠ t
    intro hst
    -- From s = t we get t ⊆ s, contradicting ¬ t ⊆ s
    apply h.2
    simpa [hst] using (Finset.subset_refl s)
  · rintro ⟨hs, hne⟩
    -- hs : s ⊆ t, hne : s ≠ t
    refine And.intro hs ?_
    -- Show ¬ t ⊆ s
    intro ht
    -- hs : s ⊆ t, ht : t ⊆ s ⇒ s = t, contradicting hne
    apply hne
    exact subset_antisymm hs ht
