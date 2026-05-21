import Mathlib

-- 71. Induction preserves irreducible representations in some semi-simple cases.
lemma ind_irreducible_of_index_prime
    {k G : Type*} [Field k] [Group G]
    {S : Subgroup G} (h : Nat.Prime (Subgroup.index S))
    (A : Rep k S) [Irreducible A] :
    Irreducible ((Rep.indFunctor k S.subtype).obj A) ∨
      IsEmpty ((Rep.indFunctor k S.subtype).obj A) := by
  sorry
