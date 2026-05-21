import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 69. Norm of ofDistribMulAction equals sum over group action
lemma Representation.norm_ofDistribMulAction_eq'
    {k G A : Type*} [CommSemiring k] [Group G] [Fintype G]
    [AddCommMonoid A] [Module k A]
    [DistribMulAction G A] [SMulCommClass G k A] :
    Representation.norm (ρ := Representation.ofDistribMulAction k G A)
    = LinearMap.pi (fun _ => Distribution.toLinearMap) := by
  sorry
