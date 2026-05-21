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
lemma VectorField.mlieBracketWithin_congr_nhds
    {V V' W W' : Π x : M, TangentSpace I x} {s : Set M} {x : M}
    (hV : V =ᶠ[𝓝[s] x] V') (hW : W =ᶠ[𝓝[s] x] W') :
    VectorField.mlieBracketWithin I V W s x =
      VectorField.mlieBracketWithin I V' W' s x := by
  sorry
