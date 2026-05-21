import Mathlib

-- 6. Interaction with invariants / coinvariants in degree 0

lemma groupHomology.H0Iso_invariants_dual
    {k G : Type*} [Field k] [Group G]
    (A : Rep k G) :
    (groupHomology.H0Iso A).hom ≫
      (ModuleCat.dualFunctor.obj _).map
        (groupHomology.H0Iso A).inv =
      (Rep.invariantsFunctor k G).map A := by
  sorry
