import Mathlib

lemma RCLike.normSq_inv' (K : Type*) [RCLike K] (z : K) :
    RCLike.normSq z⁻¹ = (RCLike.normSq z)⁻¹ := by
  simpa using (RCLike.normSq_inv (z := z) : RCLike.normSq z⁻¹ = (RCLike.normSq z)⁻¹)
