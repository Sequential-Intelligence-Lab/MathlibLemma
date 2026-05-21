import Mathlib

-- 71
lemma PreGaloisCategory.IsFundamentalGroup.G_action_faithful_on_galois
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [FiberFunctor F]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) [IsGalois X] :
    Function.Injective fun g : G =>
      fun x : F.obj X => g • x := by
  sorry
