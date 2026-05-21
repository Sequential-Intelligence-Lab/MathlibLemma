import Mathlib

lemma Finset.subset_of_ssubset_or_eq {α} {s t : Finset α}
    (h : s ⊂ t ∨ s = t) : s ⊆ t := by
  cases h with
  | inl hss =>
      exact (Finset.ssubset_iff_subset_ne.mp hss).1
  | inr hEq =>
      simpa [hEq] using (Finset.subset_refl t)