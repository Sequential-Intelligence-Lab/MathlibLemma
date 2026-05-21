import Mathlib

lemma dotProduct_sum_left [Fintype m] [NonUnitalNonAssocSemiring α]
    {ι} (s : Finset ι) (u : ι → m → α) (v : m → α) :
    (∑ i in s, u i) ⬝ᵥ v = ∑ i in s, u i ⬝ᵥ v := by
  sorry
