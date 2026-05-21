import Mathlib

/-- In an abelian category with an injective cogenerator, `Ext¹` detects monomorphisms. -/
lemma mono_of_Ext1_zero
  {C : Type*} [Category C] [Abelian C]
  (G : C) [Injective G] (hG : IsCogenerator G)
  {X Y : C} (f : X ⟶ Y)
  (hExt : ∀ Z : C, Ext¹ C Y Z ⟶ Ext¹ C X Z = 0) :
  Mono f := by
  sorry
