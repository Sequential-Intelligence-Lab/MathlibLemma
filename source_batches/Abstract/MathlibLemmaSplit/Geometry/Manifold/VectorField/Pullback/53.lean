import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {H : Type*} [TopologicalSpace H]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {I : ModelWithCorners 𝕜 E H}
variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable {H' : Type*} [TopologicalSpace H']
variable {E' : Type*} [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
variable {I' : ModelWithCorners 𝕜 E' H']
variable {M' : Type*} [TopologicalSpace M'] [ChartedSpace H' M']
variable {H'' : Type*} [TopologicalSpace H'']
variable {E'' : Type*} [NormedAddCommGroup E''] [NormedSpace 𝕜 E'']
variable {I'' : ModelWithCorners 𝕜 E'' H'']
variable {M'' : Type*} [TopologicalSpace M''] [ChartedSpace H'' M'']
variable {s t u : Set M} {s' t' : Set M'} {x y z : M} {x' : M'}
variable {f g h : M → M'} {V W : ∀ x : M, TangentSpace I x}
variable {V' W' : ∀ x : M', TangentSpace I' x}
variable {n m : WithTop ℕ∞}

/-! ### Basic properties of `IsManifold` and `minSmoothness` -/
lemma VectorField.mpullbackWithin_prod
    {f₁ : M → M'} {f₂ : M → M''} {s : Set M}
    {V₁ : ∀ x : M', TangentSpace I' x}
    {V₂ : ∀ x : M'', TangentSpace I'' x} :
    (fun x =>
      (VectorField.mpullbackWithin I I' f₁ V₁ s x,
       VectorField.mpullbackWithin I I'' f₂ V₂ s x)) =
    VectorField.mpullbackWithin I (I'.prod I'')
      (fun x => (f₁ x, f₂ x))
      (fun p => (V₁ p.1, V₂ p.2)) s := by
  sorry

/-! ### Compatibility with restrictions to submanifolds (schematic) -/

variable {K : Type*} [TopologicalSpace K]
variable {IK : ModelWithCorners 𝕜 E K}
variable {N : Type*} [TopologicalSpace N] [ChartedSpace K N]
