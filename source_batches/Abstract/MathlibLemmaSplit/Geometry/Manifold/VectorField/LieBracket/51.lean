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
lemma exists_integral_curve_of_vectorField
    {V : Π x : M, TangentSpace I x}
    (hV : ContMDiff I I.tangent 1 (fun x ↦ (V x : TangentBundle I M)))
    (x₀ : M) :
    ∃ (γ : ℝ → M), γ 0 = x₀ ∧
      ∀ t, (VectorField.mpullback I 𝓘(𝕜, E₁) (extChartAt I x₀) V) (γ t)
        = (mfderiv I 𝓘(𝕜, E₁) (extChartAt I x₀) (γ t)) (deriv γ t) := by
  sorry
