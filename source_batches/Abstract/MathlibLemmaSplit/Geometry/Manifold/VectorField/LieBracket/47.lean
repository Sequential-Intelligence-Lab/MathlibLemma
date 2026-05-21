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
lemma VectorField.mpullbackWithin_comp_subset
    {f : M → N} {g : N → M} {s : Set M} {t : Set N}
    (hf : MapsTo f s t) (hg : MapsTo g t s)
    (V : Π x : M, TangentSpace I x) :
    VectorField.mpullbackWithin I I g
      (VectorField.mpullbackWithin I I f V s) t =
      VectorField.mpullbackWithin I I (fun x ↦ x) V s := by
  sorry
