import Mathlib

lemma dotProduct_congr [Fintype m] [NonUnitalNonAssocSemiring α]
    {v v' w w' : m → α}
    (hv : ∀ i, v i = v' i) (hw : ∀ i, w i = w' i) :
    v ⬝ᵥ w = v' ⬝ᵥ w' := by
  classical
  -- Turn pointwise equalities into function equalities
  have hv' : v = v' := funext hv
  have hw' : w = w' := funext hw
  -- Rewrite using these equalities
  simpa [hv', hw']
