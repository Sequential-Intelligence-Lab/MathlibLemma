import Mathlib

/-- Newton map is equivariant with respect to restriction of scalars along an algebra hom. -/
lemma Polynomial.newtonMap_comp_AlgHom_apply
    {R S T : Type*} [CommRing R] [CommRing S] [CommRing T]
    [Algebra R S] [Algebra R T] [Algebra S T]
    (P : R[X]) (f : S →ₐ[R] T) (x : S) :
    f (P.newtonMap x) = (P.map (algebraMap R T)).newtonMap (f x) := by
  sorry
