import Mathlib

lemma Finset.ssubset_ne {α} {s t : Finset α} (h : s ⊂ t) : s ≠ t := by
  intro hEq
  -- From h.1 : s ⊆ t, using s = t we get t ⊆ s
  apply h.2
  simpa [hEq] using h.1
