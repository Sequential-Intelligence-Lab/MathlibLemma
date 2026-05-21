import Mathlib

/-- Isomorphisms in a Galois category are precisely those with bijective fiber map. -/
lemma FiberFunctor.isIso_iff_bijective
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F : C ⥤ FintypeCat) [PreGaloisCategory.FiberFunctor F]
    {X Y : C} (f : X ⟶ Y) :
    IsIso f ↔ Function.Bijective (fun x => (F.map f) x) := by
  sorry
