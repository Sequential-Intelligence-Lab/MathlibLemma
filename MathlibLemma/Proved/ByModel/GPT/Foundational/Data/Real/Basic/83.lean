import Mathlib

lemma IsPowMul.map_pow_le {R : Type*} [Monoid R]
    {f : R → ℝ} (hf : IsPowMul f) (a : R) (n : ℕ) (hn : 1 ≤ n) :
    |f (a ^ n)| = |f a ^ n| := by
  -- `hf` gives `f (a ^ n) = f a ^ n` for `n ≥ 1`, and we just
  -- rewrite under the absolute value using this equality.
  simpa [hf a hn]