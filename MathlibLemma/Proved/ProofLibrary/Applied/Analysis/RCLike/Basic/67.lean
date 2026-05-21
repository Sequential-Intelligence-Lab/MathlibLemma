import Mathlib

lemma RCLike.conj_zsmul (K : Type*) [RCLike K] (z : K) (n : ℤ) :
    star (n • z) = n • star z := by
  -- Use the fact that `star` is an additive monoid hom and thus respects `zsmul`.
  simpa using
    (starAddMonoid.starAddEquiv.toAddMonoidHom.map_zsmul z n)
