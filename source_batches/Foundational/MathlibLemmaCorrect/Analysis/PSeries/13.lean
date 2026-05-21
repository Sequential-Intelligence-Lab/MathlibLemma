import Mathlib

lemma Finset.sum_range_antitone_le_head {M : Type*} [CanonicallyOrderedAddMonoid M]
    {f : ℕ → M} (hf : ∀ ⦃m n⦄, m ≤ n → f n ≤ f m) (n : ℕ) :
    (∑ k ∈ Finset.range n, f k) ≤ n • f 0 := by
  sorry
