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
lemma Filter.eventuallyEq_nhds_nhds_iff {α : Type*} [TopologicalSpace α]
    {x y : α} {f g : α → β} :
    f =ᶠ[𝓝 x ⊓ 𝓝 y] g ↔
      (f =ᶠ[𝓝 x] g) ∧ (f =ᶠ[𝓝 y] g) := by
  sorry
