import Mathlib

lemma RCLike.normSq_mul' (K : Type*) [RCLike K] (z w : K) :
    RCLike.normSq (z * w) = RCLike.normSq z * RCLike.normSq w := by
  simpa using (RCLike.normSq_mul (z := z) (w := w))