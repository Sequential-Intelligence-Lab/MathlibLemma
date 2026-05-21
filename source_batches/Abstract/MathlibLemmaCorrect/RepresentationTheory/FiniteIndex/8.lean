import Mathlib

-- 9. Naturality of `indToCoind` with respect to morphisms of representations.
lemma indToCoind_naturality
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    {A B : Rep k S} (f : A ⟶ B) :
    Rep.indToCoind B ∘ₗ (Rep.ind S.subtype).map f =
      (Rep.coind S.subtype).map f ∘ₗ Rep.indToCoind A := by
  sorry
