import Mathlib

-- 39. Induction of a simple representation is semisimple over an algebraically closed field.
lemma ind_simple_semisimple
    {k G : Type*} [Field k] [IsAlgClosed k] [Group G]
    {S : Subgroup G} [Fintype G] [Fintype S]
    (A : Rep k S) [Simple A] :
    IsSemisimple k ((Rep.indFunctor k S.subtype).obj A) := by
  sorry
