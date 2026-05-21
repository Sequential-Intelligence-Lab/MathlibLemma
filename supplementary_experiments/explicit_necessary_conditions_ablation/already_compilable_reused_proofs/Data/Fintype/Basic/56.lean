import Mathlib

lemma Multiset.count_univ_eq_card [DecidableEq α] [Fintype α] :
    (Finset.univ.val.count = fun a : α => 1) := by
  funext a
  simpa using Multiset.count_univ (a := a)
