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
lemma integral_curve_unique
    {V : Π x : M, TangentSpace I x}
    (hV : ContMDiff I I.tangent 1 (fun x ↦ (V x : TangentBundle I M)))
    {γ₁ γ₂ : ℝ → M} {x₀ : M}
    (hγ₁ : γ₁ 0 = x₀)
    (hγ₂ : γ₂ 0 = x₀)
    (hODE₁ : ∀ t,
      (VectorField.mpullback I 𝓘(𝕜, E₁) (extChartAt I x₀) V) (γ₁ t)
        = (mfderiv I 𝓘(𝕜, E₁) (extChartAt I x₀) (γ₁ t)) (deriv γ₁ t))
    (hODE₂ : ∀ t,
      (VectorField.mpullback I 𝓘(𝕜, E₁) (extChartAt I x₀) V) (γ₂ t)
        = (mfderiv I 𝓘(𝕜, E₁) (extChartAt I x₀) (γ₂ t)) (deriv γ₂ t)) :
    γ₁ = γ₂ := by
  sorry
