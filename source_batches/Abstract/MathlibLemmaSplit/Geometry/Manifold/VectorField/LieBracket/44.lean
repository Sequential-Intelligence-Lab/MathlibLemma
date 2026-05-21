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
lemma VectorField.mpullback_comp
    {f : M → N} {g : N → M}
    (V : Π x : M, TangentSpace I x)
    (hfg : g ∘ f = id)
    (hf : ContMDiff I I 2 f)
    (hg : ContMDiff I I 2 g) :
    VectorField.mpullback I I f (VectorField.mpullback I I g V) =
      V := by
  sorry
