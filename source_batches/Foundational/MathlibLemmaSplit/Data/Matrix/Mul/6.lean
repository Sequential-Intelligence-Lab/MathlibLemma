import Mathlib

lemma dotProduct_eq_zero_of_support_disjoint [Fintype m] [DecidableEq m]
    [NonUnitalNonAssocSemiring α]
    (v w : m → α)
    (hv : ∀ i ∉ (Finset.univ.filter fun j => v j ≠ 0), v i = 0)
    (hw : ∀ i ∉ (Finset.univ.filter fun j => w j ≠ 0), w i = 0)
    (hdisj :
      Disjoint
        (Finset.univ.filter fun j => v j ≠ 0)
        (Finset.univ.filter fun j => w j ≠ 0)) :
    v ⬝ᵥ w = 0 := by
  sorry
