import Mathlib

/-- Any endomorphism of a Galois object is invertible. -/
lemma galois_end_is_iso
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C]
    (A : C) [IsGalois A]
    (f : A ⟶ A) :
    IsIso f := by
  sorry
