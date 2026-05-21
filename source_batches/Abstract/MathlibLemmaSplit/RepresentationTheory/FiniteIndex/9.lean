import Mathlib

-- 10. `indToCoind` is compatible with direct sums.
lemma indToCoind_directSum
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A B : Rep k S) :
    Rep.indToCoind (A ⊞ B) =
      ((Rep.indToCoind A).coprod (Rep.indToCoind B)) := by
  sorry
