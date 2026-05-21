import Mathlib

-- 80. `indCoindIso` gives isometry w.r.t. natural inner product on characters for finite groups.
lemma indCoindIso_character_inner_product
    {k G : Type*} [IsROrC k] [Group G] [Fintype G]
    {S : Subgroup G} [Fintype S] [S.FiniteIndex]
    (A : Rep k S) :
    Complex.inner (Rep.character k ((Rep.indFunctor k S.subtype).obj A))
                  (Rep.character k ((Rep.indFunctor k S.subtype).obj A)) =
    Complex.inner (Rep.character k ((Rep.coindFunctor k S.subtype).obj A))
                  (Rep.character k ((Rep.coindFunctor k S.subtype).obj A)) := by
  sorry
