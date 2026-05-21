import Mathlib

lemma Finset.sum_range_succ_antitone_le {M : Type*} [CanonicallyOrderedAddMonoid M]
    {f : ℕ → M} (hf : ∀ ⦃m n⦄, m ≤ n → f n ≤ f m) (n : ℕ) :
    (∑ k ∈ Finset.range (n + 1), f k) ≤ (n + 1) • f 0 := by
  sorry
