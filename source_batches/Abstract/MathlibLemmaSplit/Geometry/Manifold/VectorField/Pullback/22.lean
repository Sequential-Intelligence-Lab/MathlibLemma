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
lemma VectorField.mpullback_comp_mpullback_eq_id
    {f : M → M'} {g : M' → M}
    (hf : ∀ x, (mfderiv I I' f x).IsInvertible)
    (hg : ∀ x, (mfderiv I' I g x).IsInvertible)
    (hfg : ∀ x, g (f x) = x)
    (hgf : ∀ x', f (g x') = x') :
    ∀ V : ∀ x : M, TangentSpace I x,
      VectorField.mpullback I I' f
        (VectorField.mpullback I' I g V)
      = V := by
  sorry

/-! ### Interaction with `TangentBundle` and coordinate charts -/
