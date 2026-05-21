import Mathlib

/-- The fixed points of a Galois group action on a fiber correspond to morphisms
from the terminal object. -/
lemma fixed_points_of_galois_action_terminal_morphisms
    {C : Type u} [Category C] [HasTerminal C]
    [PreGaloisCategory.GaloisCategory C]
    (φ : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor φ]
    (X : C) :
    True := by
  sorry
