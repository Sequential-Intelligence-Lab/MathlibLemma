import Mathlib

lemma chainsFunctor_preserves_cokernel
    {k G : Type _} [CommRing k] [Group G]
    {A B : Rep k G} (f : A ⟶ B) (n : ℕ) :
    Nonempty
      ((HomologicalComplex.eval _ _ n).map
          ((chainsFunctor k G).map (Rep.cokernel₄ f)) ≅
       HomologicalComplex.cokernel
          ((chainsFunctor k G).map f)) := by
  sorry
