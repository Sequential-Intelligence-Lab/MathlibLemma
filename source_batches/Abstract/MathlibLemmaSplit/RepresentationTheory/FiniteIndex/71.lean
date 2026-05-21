import Mathlib

-- 72. Coinduction preserves irreducible representations in some semi-simple cases.
lemma coind_irreducible_of_index_prime
    {k G : Type*} [Field k] [Group G]
    {S : Subgroup G} (h : Nat.Prime (Subgroup.index S))
    (A : Rep k S) [Irreducible A] :
    Irreducible ((Rep.coindFunctor k S.subtype).obj A) ∨
      IsEmpty ((Rep.coindFunctor k S.subtype).obj A) := by
  sorry
