import Mathlib

-- 3. Support of `indToCoindAux` equals the right coset of `S` containing `g`.
lemma support_indToCoindAux_eq_orbit
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) (g : G) (a : A) (ha : a ≠ 0) :
    (Rep.indToCoindAux A g a).support =
      MulAction.orbit S g := by
  sorry
