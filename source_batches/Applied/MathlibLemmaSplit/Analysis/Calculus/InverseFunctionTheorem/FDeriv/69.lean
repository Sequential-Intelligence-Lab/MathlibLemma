import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 70. Strict derivative of a function `E → E` with derivative the identity implies local diffeomorphism. -/
lemma HasStrictFDerivAt.id_like_local_diffeomorph
    [CompleteSpace E]
    {f : E → E} {x : E}
    (hf : HasStrictFDerivAt f (ContinuousLinearMap.id 𝕜 E) x) :
    ∃ s ∈ 𝓝 x, ∃ t ∈ 𝓝 (f x), ∀ y ∈ s, ∀ z ∈ t, f y = z → y = z := by
  sorry
