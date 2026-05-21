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
lemma VectorField.mlieBracketWithin_eq_zero_of_eq_on
    {V W : Π x : M, TangentSpace I x} {s : Set M} {x : M}
    (hV : EqOn V (fun _ ↦ 0) s)
    (hW : EqOn W (fun _ ↦ 0) s)
    (hx : x ∈ s) :
    VectorField.mlieBracketWithin I V W s x = 0 := by
  sorry
