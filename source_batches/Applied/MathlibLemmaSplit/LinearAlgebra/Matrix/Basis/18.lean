import Mathlib

lemma Basis.toMatrix_map_range_subtype
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (s : Set ι) (hs : s.Subsingleton → False) :
  (e.restrict s).toMatrix (fun i ↦ (e (Subtype.val i))) =
    1 := by
  sorry
