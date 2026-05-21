import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 60. Two local inverses that coincide on a neighborhood of a point are equal as functions near that point. -/
lemma localInverse_eq_of_eventuallyEq
    [CompleteSpace E]
    {f : E → F} {f₁' f₂' : E ≃L[𝕜] F} {x : E}
    (hf₁ : HasStrictFDerivAt f (f₁' : E →L[𝕜] F) x)
    (hf₂ : HasStrictFDerivAt f (f₂' : E →L[𝕜] F) x)
    (h : ∀ᶠ y in 𝓝 (f x), hf₁.localInverse f f₁' x y =
                           hf₂.localInverse f f₂' x y) :
    ∀ᶠ y in 𝓝 (f x), hf₁.localInverse f f₁' x y =
                     hf₂.localInverse f f₂' x y := by
  -- This is essentially tautological but would not be immediate `simp` or `trivial`.
  exact h
