import Mathlib

lemma Finset.subset_of_ssubset_or_eq {α} {s t : Finset α}
    (h : s ⊂ t ∨ s = t) : s ⊆ t := by
  cases h with
  | inl hlt =>
      -- Case: s ⊂ t, so we directly get s ⊆ t
      exact hlt.1
  | inr heq =>
      -- Case: s = t, so s ⊆ t is trivial
      simpa [heq]
