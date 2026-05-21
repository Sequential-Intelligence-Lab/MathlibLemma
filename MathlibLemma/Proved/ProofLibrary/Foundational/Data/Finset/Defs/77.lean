import Mathlib

lemma Finset.empty_ssubset_iff {α} {s : Finset α} :
    (∅ : Finset α) ⊂ s ↔ s ≠ ∅ := by
  constructor
  · intro h
    -- h : (∅ : Finset α) ⊂ s, i.e. h.1 : ∅ ⊆ s and h.2 : ¬ s ⊆ ∅
    intro hs
    -- From hs : s = ∅, we get s ⊆ ∅, contradicting h.2
    have hsSub : s ⊆ (∅ : Finset α) := by
      -- rewrite s as ∅ using hs, and use reflexivity of subset
      simpa [hs] using (subset_rfl : (∅ : Finset α) ⊆ (∅ : Finset α))
    exact h.2 hsSub
  · intro hs
    -- Want to show: (∅ : Finset α) ⊂ s
    -- This is (∅ ⊆ s) ∧ ¬ s ⊆ ∅
    refine And.intro ?hsubset ?hnot
    · -- ∅ ⊆ s
      exact empty_subset _
    · -- ¬ s ⊆ ∅
      intro hsub
      apply hs
      -- From s ⊆ ∅ and ∅ ⊆ s we get s = ∅
      exact subset_antisymm hsub (empty_subset _)
