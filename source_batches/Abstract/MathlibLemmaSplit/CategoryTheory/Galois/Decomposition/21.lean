import Mathlib

/-- Decomposition of an object in a Galois category into connected components is unique
up to permutation of components and isomorphism. -/
lemma connected_components_decomp_unique
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (X : C)
    {ι₁ ι₂ : Type v} (f₁ : ι₁ → C) (f₂ : ι₂ → C)
    (g₁ : (i : ι₁) → f₁ i ⟶ X) (g₂ : (i : ι₂) → f₂ i ⟶ X)
    (hcol₁ : IsColimit (Cofan.mk X g₁))
    (hcol₂ : IsColimit (Cofan.mk X g₂))
    (hconn₁ : ∀ i, IsConnected (f₁ i))
    (hconn₂ : ∀ i, IsConnected (f₂ i))
    [Finite ι₁] [Finite ι₂] :
    ∃ (e : ι₁ ≃ ι₂),
      ∀ i, Nonempty (f₁ i ≅ f₂ (e i)) := by
  sorry
