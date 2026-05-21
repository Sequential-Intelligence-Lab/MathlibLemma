import Mathlib

lemma Finset.subset_iff_ssubset_or_eq' {α} {s t : Finset α} :
    s ⊆ t ↔ s ⊂ t ∨ s = t := by
  classical
  constructor
  · intro h
    by_cases hEq : s = t
    · right
      exact hEq
    · left
      -- Use characterization of strict subset as subset ∧ ≠
      exact (ssubset_iff_subset_ne).2 ⟨h, hEq⟩
  · intro h
    cases h with
    | inl hss =>
        -- Extract the subset part from strict subset
        exact (ssubset_iff_subset_ne).1 hss |>.1
    | inr hEq =>
        -- If s = t, subset is reflexive
        have : s ⊆ s := by
          intro x hx
          exact hx
        simpa [hEq] using this