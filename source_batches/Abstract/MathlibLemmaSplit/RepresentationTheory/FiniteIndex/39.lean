import Mathlib

-- 40. Coinduction of a simple representation is semisimple over an algebraically closed field.
lemma coind_simple_semisimple
    {k G : Type*} [Field k] [IsAlgClosed k] [Group G]
    {S : Subgroup G} [Fintype G] [Fintype S]
    (A : Rep k S) [Simple A] :
    IsSemisimple k ((Rep.coindFunctor k S.subtype).obj A) := by
  sorry
