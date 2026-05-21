import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Representation.tprod_trivial_trivial
    {k G V W : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W] :
    Representation.tprod
      (Representation.trivial k G V)
      (Representation.trivial k G W)
    = Representation.trivial k G (TensorProduct k V W) := by
  -- We need to show that the tensor product of two trivial representations is trivial.
  -- By definition, a trivial representation maps every group element to the identity transformation.
  -- The tensor product of two identity transformations is the identity transformation on the tensor product space.
  -- Therefore, the tensor product of two trivial representations is trivial.
  ext
  simp [Representation.tprod_apply, Representation.trivial_apply]
  -- `ext` is used to extensionally prove equality of functions.
  -- `simp` simplifies the expression using the definitions of `tprod_apply` and `trivial_apply`.
  -- `Representation.tprod_apply` defines the application of the tensor product representation.
  -- `Representation.trivial_apply` defines the application of the trivial representation.
  -- Since both representations are trivial, their tensor product is also trivial.
  <;> aesop