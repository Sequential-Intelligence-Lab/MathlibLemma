import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 45. Tensor product of norms equals norm of tensor product representation
lemma Representation.norm_tprod
    {k G V W : Type*} [CommSemiring k] [Group G] [Fintype G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V) (ρW : Representation k G W) :
    Representation.norm (ρ := ρV.tprod ρW)
    = TensorProduct.map ρV.norm ρW.norm := by
  sorry
