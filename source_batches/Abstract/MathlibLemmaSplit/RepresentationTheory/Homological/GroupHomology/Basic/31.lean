import Mathlib

lemma groupHomology.groupHomologyIso_naturality_resolution
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) (n : ℕ)
    (P Q : ProjectiveResolution (Rep.trivial k G k))
    (f : P ⟶ Q) :
    (groupHomology.groupHomologyIso (k:=k) (G:=G) A n P).hom ≫
      ((Q.complex.coinvariantsTensorObj A).homologyFunctor.map
        ((HomologicalComplex.Hom.sqToHom f).app _)) =
    (groupHomology.groupHomologyIso (k:=k) (G:=G) A n Q).hom := by
  sorry
