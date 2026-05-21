import Mathlib

-- 29. Character of induced representation equals corestriction of character for finite groups.
lemma char_ind_eq_coind_char
    {k G : Type*} [Field k] [Group G] [Fintype G]
    {S : Subgroup G} [Fintype S] [S.FiniteIndex]
    (A : Rep k S) :
    Rep.character k ((Rep.indFunctor k S.subtype).obj A) =
      Rep.character k ((Rep.coindFunctor k S.subtype).obj A) := by
  sorry
