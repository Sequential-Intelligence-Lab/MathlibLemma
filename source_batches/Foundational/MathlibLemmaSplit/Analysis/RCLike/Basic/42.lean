import Mathlib

lemma RCLike.im_pow (K : Type*) [RCLike K] (z : K) (n : ℕ) :
    RCLike.im (z ^ n) =
      (∑ k in Finset.range (n + 1),
        RCLike.re z ^ k * RCLike.im z ^ (n - k) *
          ((-1) ^ ((n - k - 1) / 2))) := by
  sorry
