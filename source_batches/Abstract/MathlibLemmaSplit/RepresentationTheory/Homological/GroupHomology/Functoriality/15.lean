import Mathlib

lemma groupHomology.cyclesMap_res_comp
    {k G : Type*} [CommRing k] [Group G]
    {A B C : Rep k G}
    (φ : A ⟶ B) (ψ : B ⟶ C) (n : ℕ) :
    groupHomology.cyclesMap (MonoidHom.id G) (φ ≫ ψ) n =
      groupHomology.cyclesMap (MonoidHom.id G) φ n ≫
        groupHomology.cyclesMap (MonoidHom.id G) ψ n := by
  sorry
