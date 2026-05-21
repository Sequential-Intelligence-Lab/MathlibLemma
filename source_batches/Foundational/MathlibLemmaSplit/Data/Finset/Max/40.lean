import Mathlib

theorem Finset.max_lt_iff {α} [LinearOrder α] {s : Finset α} {a : WithBot α} :
    s.max < a ↔ ∀ x ∈ s, (x : WithBot α) < a := by
  sorry
