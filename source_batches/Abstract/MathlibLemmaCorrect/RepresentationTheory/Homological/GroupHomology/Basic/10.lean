import Mathlib

lemma Rep.torIso_naturality_left
    (k G : Type*) [CommRing k] [Group G]
    {A A' B : Rep k G}
    (P : ProjectiveResolution B) (n : ℕ)
    (f : A ⟶ A') :
    ((Rep.torIso (k:=k) (G:=G) A P n).hom ≫
      (P.complex.coinvariantsTensorObj A).homologyFunctor.map
        ((HomologicalComplex.Hom.sqToHom _ _).app _)) =
    (((Rep.Tor k G n).map f).app B) ≫
      (Rep.torIso (k:=k) (G:=G) A' P n).hom := by
  sorry
