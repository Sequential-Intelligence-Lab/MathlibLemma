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
  have h_main : Representation.tprod (Representation.trivial k G V) (Representation.trivial k G W) = Representation.trivial k G (TensorProduct k V W) := by
    apply MonoidHom.ext
    intro g
    apply LinearMap.ext
    intro x
    simp [Representation.tprod, Representation.trivial, LinearMap.map_smul, LinearMap.smul_apply]
    <;>
    simp_all [TensorProduct.ext_iff]
    <;>
    try ring_nf
    <;>
    try simp_all [add_smul, smul_add, smul_smul, mul_assoc]
    <;>
    try aesop
  
  exact h_main