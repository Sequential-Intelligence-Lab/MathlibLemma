import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 31. A function with strictly invertible derivative at all points of an open set is a covering map
onto its image (statement only, no actual construction). -/
lemma HasStrictFDerivAt.is_coveringOn
    [CompleteSpace E]
    {f : E → F} {s : Set E}
    (hs : IsOpen s)
    (hf : ∀ x ∈ s, ∃ f' : E ≃L[𝕜] F, HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ (c : Set (Set s)), True := by
  -- placeholder: a nontrivial topological statement, not yet formulated concretely
  sorry
