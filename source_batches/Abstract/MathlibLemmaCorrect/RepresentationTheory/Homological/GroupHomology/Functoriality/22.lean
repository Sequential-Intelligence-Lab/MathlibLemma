import Mathlib

lemma groupHomology.map_congr_monoidHom
    {k G H K : Type*} [CommRing k] [Group G] [Group H] [Group K]
    {A : Rep k G} {B : Rep k H} {C : Rep k K} (n : ℕ)
    {f₁ f₂ : G →* H} {φ : A ⟶ (Action.res _ f₁).obj B}
    (h : f₁ = f₂) :
    groupHomology.map f₁ φ n =
      groupHomology.map f₂ (by simpa [h] using φ) n := by
  sorry
