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
lemma VectorField.mlieBracket_eq_zero_of_const
    {V W : Π x : M, TangentSpace I x}
    (hV : ∃ v, ∀ x, V x = v)
    (hW : ∃ w, ∀ x, W x = w)
    (hVdiff : MDifferentiable I I.tangent (fun x ↦ (V x : TangentBundle I M)))
    (hWdiff : MDifferentiable I I.tangent (fun x ↦ (W x : TangentBundle I M))) :
    VectorField.mlieBracket I V W = 0 := by
  sorry
