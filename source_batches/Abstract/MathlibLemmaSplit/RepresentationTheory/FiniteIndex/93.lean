import Mathlib

-- 94. Induction and coinduction preserve exact sequences of representations.
lemma ind_coind_preserve_exact
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G}
    (A B C : Rep k S) (f : A ⟶ B) (g : B ⟶ C)
    (hExact : Exact f g) :
    Exact ((Rep.indFunctor k S.subtype).map f)
          ((Rep.indFunctor k S.subtype).map g) ∧
    Exact ((Rep.coindFunctor k S.subtype).map f)
          ((Rep.coindFunctor k S.subtype).map g) := by
  sorry
