import Mathlib

/-- The image of a connected object under a faithful exact functor remains connected. -/
lemma connected_of_faithful_exact_image
    {C D : Type u} [Category C] [Category D]
    (F : C ⥤ D) [Faithful F] [F.PreservesFiniteLimits] [F.PreservesFiniteColimits]
    {X : C} [IsConnected X] :
    IsConnected (F.obj X) := by
  sorry
