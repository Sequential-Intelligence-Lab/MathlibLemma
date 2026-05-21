import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]
variable {X : Type*} [TopologicalSpace X]
variable {Y : Type*} [TopologicalSpace Y]
variable {Z : Type*} [TopologicalSpace Z]

variable {ι : Type*}

/-! ## Basic filter / topology lemmas -/
lemma HasFDerivWithinAt.comp_left_nhdsWithin
    {f : E → F} {g : F → G} {s : Set E} {x : E}
    {f' : E →L[𝕜] F} {g' : F →L[𝕜] G}
    (hg : HasFDerivAt g g' (f x))
    (hf : HasFDerivWithinAt f f' s x)
    (hfs : f ⁻¹' interior (range g') ∈ 𝓝[s] x) :
    HasFDerivWithinAt (fun x ↦ g (f x)) (g' ∘L f') s x := by
  sorry
