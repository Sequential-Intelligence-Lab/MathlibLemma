import Mathlib

lemma Basis.toMatrix_restrictScalars_injective
  {ι : Type*} {R S M : Type*} [CommRing R] [CommRing S]
  [Algebra R S] [AddCommGroup M] [Module S M] [Module R M]
  [IsScalarTower R S M] [NoZeroSMulDivisors R S]
  [Fintype ι] [DecidableEq ι]
  (b : Basis ι S M) :
  Function.Injective fun v ↦
    (algebraMap R S).mapMatrix ((b.restrictScalars R).toMatrix v) := by
  sorry
