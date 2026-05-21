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
lemma VectorField.mpullbackWithin_congr
    {f f' : M → M'} {V : ∀ x : M', TangentSpace I' x}
    {s : Set M}
    (hff' : ∀ᶠ x in 𝓝[s] x, f x = f' x)
    (hder : ∀ᶠ x in 𝓝[s] x,
      mfderivWithin I I' f s x = mfderivWithin I I' f' s x) :
    ∀ᶠ x in 𝓝[s] x,
      VectorField.mpullbackWithin I I' f V s x
        = VectorField.mpullbackWithin I I' f' V s x := by
  sorry
