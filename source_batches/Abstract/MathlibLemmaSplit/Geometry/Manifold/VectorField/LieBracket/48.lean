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
lemma VectorField.mlieBracket_mpullback_comm
    {f : M → N} {V W : Π x : N, TangentSpace I x} {x : M}
    (hV : MDifferentiableAt I I.tangent (fun x ↦ (V x : TangentBundle I N)) (f x))
    (hW : MDifferentiableAt I I.tangent (fun x ↦ (W x : TangentBundle I N)) (f x))
    (hf : ContMDiffAt I I 3 f x) :
    VectorField.mpullback I I f (VectorField.mlieBracket I V W) x =
      VectorField.mlieBracket I
        (VectorField.mpullback I I f V)
        (VectorField.mpullback I I f W) x := by
  sorry

/-! ## Jacobi identity variants -/
