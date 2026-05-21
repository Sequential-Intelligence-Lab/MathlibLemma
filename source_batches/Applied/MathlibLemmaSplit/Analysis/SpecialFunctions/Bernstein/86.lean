import Mathlib

-- 87. A lemma about monotonicity of variance with respect to `x` on `[0,1/2]`
lemma variance_monotone_left
    (n : ℕ) (hn : n ≠ 0) :
    Monotone fun x : {x : I // (x : ℝ) ≤ 1/2} =>
      (∑ k : Fin (n+1), (x.1 - k/ₙ : ℝ) ^ 2 * bernstein n k x.1) := by
  sorry
