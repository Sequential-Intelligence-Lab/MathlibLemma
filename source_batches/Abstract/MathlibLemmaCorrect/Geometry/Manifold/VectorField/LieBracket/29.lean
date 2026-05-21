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
lemma VectorField.mapply_eq_mfderiv
    {V : Π x : M, TangentSpace I x} {x : M}
    (hV : MDifferentiableAt I I.tangent (fun x ↦ (V x : TangentBundle I M)) x) :
    (V x) =
      (mfderiv I 𝓘(𝕜, E₁) (extChartAt I x) x).inverse
        (mfderivWithin 𝓘(𝕜, E₁) I (extChartAt I x).symm (range I)
          (extChartAt I x x) (V x)) := by
  sorry
