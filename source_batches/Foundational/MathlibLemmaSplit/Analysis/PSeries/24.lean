import Mathlib

lemma NNReal.summable_schlomilch_nonneg_iff
    {C : ℕ} {u : ℕ → ℕ} {f : ℕ → ℝ≥0}
    (hf : ∀ ⦃m n⦄, m ≤ n → f n ≤ f m)
    (h_pos : ∀ n, 0 < u n)
    (hu : StrictMono u)
    (hC_nonzero : C ≠ 0)
    (h_succ_diff : SuccDiffBounded C u) :
    Summable (fun k : ℕ => (u (k + 1) - u k) * f (u k)) ↔ Summable f := by
  sorry
