import Mathlib

theorem Finset.lt_min_iff {α} [LinearOrder α] {s : Finset α} {a : WithTop α} :
    a < s.min ↔ ∀ x ∈ s, (a : WithTop α) < x := by
  sorry
