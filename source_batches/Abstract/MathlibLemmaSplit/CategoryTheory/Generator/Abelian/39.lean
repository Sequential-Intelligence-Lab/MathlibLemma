import Mathlib

/-- In an abelian category with a generator, well-poweredness implies essentially small
subobject categories. -/
lemma essentiallySmall_subobject_of_wellPowered
  {C : Type*} [Category C] [Abelian C] [WellPowered C]
  (X : C) :
  EssentiallySmall (Subobject X) := by
  sorry
