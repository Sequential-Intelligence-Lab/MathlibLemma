import Mathlib

lemma groupHomology.map_tensored_comm
    {k G : Type*} [CommRing k] [Group G]
    (A₁ A₂ B₁ B₂ : Rep k G)
    (φ₁ : A₁ ⟶ B₁) (φ₂ : A₂ ⟶ B₂) (n : ℕ) :
    groupHomology.map (MonoidHom.id G)
      ((Rep.tensorHom A₁ A₂ B₁ B₂).hom (φ₁, φ₂)) n =
      (groupHomology.map (MonoidHom.id G) φ₁ n).tensor
        (groupHomology.map (MonoidHom.id G) φ₂ n) := by
  sorry
