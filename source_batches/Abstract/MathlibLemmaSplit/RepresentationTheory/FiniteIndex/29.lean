import Mathlib

-- 30. `indCoindIso` respects characters.
lemma char_indCoindIso
    {k G : Type*} [Field k] [Group G] [Fintype G]
    {S : Subgroup G} [Fintype S] [S.FiniteIndex]
    (A : Rep k S) :
    Rep.character k ((Rep.indFunctor k S.subtype).obj A) =
      Rep.character k ((Rep.coindFunctor k S.subtype).obj A) := by
  sorry
