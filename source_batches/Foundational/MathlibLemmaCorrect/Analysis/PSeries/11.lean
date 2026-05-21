import Mathlib

lemma Finset.sum_Ico_antitone_le_head {M : Type*} [CanonicallyOrderedAddMonoid M]
    {f : ℕ → M} (hf : ∀ ⦃m n⦄, m ≤ n → f n ≤ f m) (m n : ℕ) :
    (∑ k ∈ Finset.Ico m n, f k) ≤ (n - m) • f m := by
  sorry
