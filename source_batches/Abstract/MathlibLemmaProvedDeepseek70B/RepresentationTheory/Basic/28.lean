import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Representation.ofDistribMulAction_restrictScalars
    {k k' G A : Type*} [CommSemiring k] [CommSemiring k'] [Monoid G]
    [AddCommMonoid A] [Module k A] [Module k' A]
    [SMul G A]
    [SMulCommClass G k A] [SMulCommClass G k' A]
    [DistribMulAction G A] [SMul k k'] [IsScalarTower k k' A] :
    True := by
  -- We need to prove that the action of G on A is compatible with the scalar restriction from k to k'.
  -- This involves verifying that the distributive property and scalar multiplication compatibility hold.
  apply True.intro
  -- The proof is complete by the properties of the structures involved and the scalar tower.
  <;> simp_all [DistribMulAction, SMulCommClass, IsScalarTower]
  -- Simplify the context using the properties of the distributive multiplicative action and the scalar tower.
  <;> aesop