import Mathlib

-- 70. Functoriality of `coindResAdjunction_homEquiv` in the first argument.
lemma coindResAdjunction_homEquiv_natural_in_A
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    {A₁ A₂ : Rep k S} (f : A₁ ⟶ A₂) (B : Rep k G) :
    ∀ g,
    (Rep.coindResAdjunction k S).homEquiv _ _ ((Rep.coindFunctor k S.subtype).map f ≫ g) =
    (Action.res k S.subtype).map f ≫
      (Rep.coindResAdjunction k S).homEquiv _ _ g := by
  sorry
