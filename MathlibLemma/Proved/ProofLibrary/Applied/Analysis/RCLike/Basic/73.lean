import Mathlib

lemma RCLike.isSelfAdjoint_ofReal (K : Type*) [RCLike K] (x : ℝ) :
    IsSelfAdjoint (RCLike.ofReal x : K) := by
  unfold IsSelfAdjoint
  -- We need to show: star (RCLike.ofReal x : K) = RCLike.ofReal x
  simpa [RCLike.star_def] using (RCLike.conj_ofReal x)
