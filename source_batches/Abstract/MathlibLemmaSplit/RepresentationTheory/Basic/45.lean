import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 46. linHom of norms equals conjugation of norms
lemma Representation.linHom_norm
    {k G V W : Type*} [CommSemiring k] [Group G] [Fintype G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V) (ρW : Representation k G W) :
    (Representation.linHom ρV ρW).norm =
      LinearMap.compRight _ ρW.norm ∘ₗ
      LinearMap.compLeft _ ρV.norm := by
  sorry
