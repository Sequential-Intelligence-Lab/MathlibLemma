import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Representation.linHom_trivial_trivial
    {k G V W : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W] :
    Representation.linHom
      (ρV := Representation.trivial k G V)
      (ρW := Representation.trivial k G W)
    = Representation.trivial k G (V →ₗ[k] W) := by
  -- Use the fact that both representations are trivial to simplify the proof.
  rw [Representation.linHom]
  -- Since both representations are trivial, the space of linear homomorphisms is the space of all linear maps.
  -- The trivial representation on the space of linear maps is the same as the trivial representation on the space of all linear maps.
  congr 1
  -- The trivial representation on the space of linear maps is the same as the trivial representation on the space of all linear maps.
  <;> simp [Representation.trivial]
  -- The trivial representation on the space of linear maps is the same as the trivial representation on the space of all linear maps.
  <;> rfl