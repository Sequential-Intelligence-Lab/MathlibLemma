import Mathlib

lemma Fintype.card_multiset (s : Multiset α) [DecidableEq α] :
    Fintype.card {x // x ∈ s} = s.toFinset.card := by
  simpa using
    (Fintype.card_of_subtype s.toFinset (by
      intro x
      simp [Multiset.mem_toFinset]))
