import Mathlib

/-- In a Galois category, the terminal object is connected if its fiber is nonempty. -/
lemma terminal_connected_of_nonempty_fiber
    {C : Type u} [Category C] [HasTerminal C]
    [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    (h : Nonempty (F.obj (⊤_ C))) :
    IsConnected (⊤_ C) := by
  sorry
