import Mathlib

-- 83. A lemma that `bernstein n k` achieves its maximum in the interior for `0 < k < n`
lemma bernstein_hasInteriorMax
    (n k : ℕ) (hk : 0 < k) (hkn : k < n) :
    ∃ x : I, IsLocalMax (fun x => bernstein n k x : I → ℝ) x ∧
      ∀ y, bernstein n k y ≤ bernstein n k x := by
  sorry
