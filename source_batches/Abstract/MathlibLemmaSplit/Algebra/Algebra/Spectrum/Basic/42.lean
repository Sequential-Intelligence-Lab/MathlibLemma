import Mathlib

lemma resolvent.hasDerivAt_filter
    {𝕂 A : Type*} [IsROrC 𝕂] [NormedRing A] [NormedAlgebra 𝕂 A]
    (a : A) (z : 𝕂)
    (hz : z ∈ resolventSet 𝕂 a) :
    ∀ᶠ w in 𝓝 z, HasDerivAt (fun t => spectrum.resolvent a t) (spectrum.resolvent a z ^ 2) w := by
  sorry
