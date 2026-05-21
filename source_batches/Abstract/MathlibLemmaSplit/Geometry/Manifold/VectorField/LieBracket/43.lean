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
lemma VectorField.mlieBracketWithin_eq_mlieBracket_of_isOpen
    {V W : Π x : M, TangentSpace I x} {s : Set M} {x : M}
    (hs : IsOpen s) (hx : x ∈ s) :
    VectorField.mlieBracketWithin I V W s x =
      VectorField.mlieBracket I V W x := by
  sorry

/-! ## Interaction with smooth maps / pullbacks -/

variable [ChartedSpace H₁ N] [IsManifold I 2 N]
