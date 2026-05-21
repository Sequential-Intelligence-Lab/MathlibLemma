import Mathlib

lemma groupHomology.functor_exact_δ_natural
    {k G : Type _} [CommRing k] [Group G]
    (F : Rep k G ⥤ Rep k G)
    [F.PreservesFiniteLimits] [F.PreservesFiniteColimits]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) :
    groupHomology.δ (X := X.map F)
      (by
        have := hX
        admit : ShortExact (X.map F))
      (n + 1) n rfl =
    groupHomology.map (MonoidHom.id G)
      ((HomologicalComplex.eval _ _ n).map
        (ShortComplex.map_f F X)) (n) := by
  sorry
