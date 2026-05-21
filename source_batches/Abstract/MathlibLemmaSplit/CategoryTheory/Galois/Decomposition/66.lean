import Mathlib

/-- The category of Galois objects in a Galois category is essentially small. -/
lemma galois_subcategory_essentiallySmall
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C] :
    CategoryTheory.EssentiallySmall {X : C // IsGalois X} := by
  sorry
