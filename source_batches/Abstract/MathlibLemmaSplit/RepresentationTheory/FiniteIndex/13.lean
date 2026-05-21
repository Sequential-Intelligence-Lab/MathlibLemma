import Mathlib

-- 14. `coindToInd` applied to a function supported in a single right coset.
lemma coindToInd_of_support_single_coset
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G} [S.FiniteIndex]
    (A : Rep k S) (g : G) (f : Rep.coind S.subtype A)
    (h : f.1.support ⊆ {x | (QuotientGroup.rightRel S).r x g}) :
    Rep.coindToInd A f =
      Rep.IndV.mk S.subtype _ g (f.1 g) := by
  sorry
