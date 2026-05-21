import Mathlib

/-- Any object in a Galois category is a finite coproduct of Galois objects
iff every connected object is Galois. -/
lemma all_connected_galois_iff_decomp_into_galois
    {C : Type u} [Category C]
    [PreGaloisCategory.GaloisCategory C] :
    (∀ X : C, IsConnected X → IsGalois X) ↔
    (∀ X : C, ∃ (ι : Type) [Finite ι] (f : ι → C), (∀ i, IsGalois (f i)) ∧
      Nonempty (∐ f ≅ X)) := by
  sorry
