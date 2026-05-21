import Mathlib

-- 69. Functoriality of `resIndAdjunction_homEquiv` in the second argument.
lemma resIndAdjunction_homEquiv_natural_in_B
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) {B₁ B₂ : Rep k G} (f : B₁ ⟶ B₂) :
    ∀ g,
    (Rep.resIndAdjunction k S).homEquiv _ _ (g ≫
      (Action.res k S.subtype).map f) =
    ((Rep.indFunctor k S.subtype).map f) ≫
      (Rep.resIndAdjunction k S).homEquiv _ _ g := by
  sorry
