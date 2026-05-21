import Mathlib

lemma Finset.subset_iff_ssubset_or_eq {α} {s t : Finset α} :
    s ⊆ t ↔ s ⊂ t ∨ s = t := by
  constructor
  · intro hst
    by_cases hEq : s = t
    · -- If s = t, we are in the equality case.
      right
      exact hEq
    · -- If s ≠ t, we show s ⊂ t.
      left
      refine ⟨hst, ?_⟩
      intro hts
      apply hEq
      -- Show s = t from mutual subset using extensionality
      apply Finset.ext
      intro a
      constructor
      · intro ha
        exact hst ha
      · intro ha
        exact hts ha
  · intro h
    -- Need to show s ⊆ t
    intro a ha
    rcases h with hssub | hEq
    · -- s ⊂ t implies s ⊆ t
      exact hssub.1 ha
    · -- s = t implies s ⊆ t by rewriting
      simpa [hEq] using ha