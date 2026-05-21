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
lemma VectorField.mlieBracket_within_eq_of_support_disjoint
    {V W : Π x : M, TangentSpace I x} {s t : Set M} {x : M}
    (hVs : Support (fun x ↦ (V x : TangentBundle I M)) ⊆ s)
    (hWt : Support (fun x ↦ (W x : TangentBundle I M)) ⊆ t)
    (hdisj : Disjoint s t) :
    VectorField.mlieBracketWithin I V W (s ∪ t) x =
      VectorField.mlieBracketWithin I V W s x := by
  sorry
