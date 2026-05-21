import Mathlib

lemma dotProduct_sum_right [Fintype m] [NonUnitalNonAssocSemiring α]
    {ι} (s : Finset ι) (u : m → α) (v : ι → m → α) :
    u ⬝ᵥ (∑ i in s, v i) = ∑ i in s, u ⬝ᵥ v i := by
  sorry
