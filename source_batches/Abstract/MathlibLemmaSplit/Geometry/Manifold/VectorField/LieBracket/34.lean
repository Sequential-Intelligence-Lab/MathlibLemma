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
lemma VectorField.mlieBracketWithin_comp_chart_symm
    {V W : Π x : H₁, TangentSpace 𝓘(𝕜, E₁) x}
    (x₀ : M) (s : Set H₁) :
    VectorField.mlieBracketWithin 𝓘(𝕜, E₁) V W s (extChartAt I x₀ x₀) =
      VectorField.mlieBracketWithin I
        (fun x ↦ (VectorField.mpullback I 𝓘(𝕜, E₁) (extChartAt I x₀).symm V x))
        (fun x ↦ (VectorField.mpullback I 𝓘(𝕜, E₁) (extChartAt I x₀).symm W x))
        ((extChartAt I x₀).symm ⁻¹' s) x₀ := by
  sorry
