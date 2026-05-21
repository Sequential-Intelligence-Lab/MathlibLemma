import Mathlib

lemma Finset.ssubset_of_subset_of_card_ne {α} [DecidableEq α] {s t : Finset α}
    (h₁ : s ⊆ t) (h₂ : s.card ≠ t.card) : s ⊂ t := by
  -- A strict subset is a subset plus the negation of the reverse subset
  refine ⟨h₁, ?_⟩
  intro hts
  -- From `s ⊆ t` and `t ⊆ s`, we get `s = t`
  have hEq : s = t := by
    ext x
    constructor
    · intro hx
      exact h₁ hx
    · intro hx
      exact hts hx
  -- This equality contradicts the inequality of cardinals
  apply h₂
  simpa [hEq]