import Mathlib

-- 17. `indCoindIso` respects direct sums.
lemma indCoindIso_directSum
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)]
    [S.FiniteIndex]
    (A B : Rep k S) :
    Rep.indCoindIso (A ⊞ B) =
      (Rep.indCoindIso A).coprod (Rep.indCoindIso B) := by
  sorry
