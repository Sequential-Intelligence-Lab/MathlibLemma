import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem TensorProduct.congrIsometry_toLinearIsometry
    {𝕜 E F G H : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    (f : E ≃ₗᵢ[𝕜] G) (g : F ≃ₗᵢ[𝕜] H) :
    (TensorProduct.congrIsometry f g).toLinearIsometry =
      TensorProduct.mapIsometry f.toLinearIsometry g.toLinearIsometry := by
  have h1 : ∀ (x : E) (y : F), ((TensorProduct.congrIsometry f g).toLinearIsometry) (x ⊗ₜ y) =
      (TensorProduct.mapIsometry f.toLinearIsometry g.toLinearIsometry) (x ⊗ₜ y) := by
    intros x y
    simp [TensorProduct.congrIsometry, TensorProduct.mapIsometry]
  apply LinearIsometry.ext
  intro x
  have h2 : ((TensorProduct.congrIsometry f g).toLinearIsometry) x =
      (TensorProduct.mapIsometry f.toLinearIsometry g.toLinearIsometry) x := by
    induction x using TensorProduct.induction_on with
    | zero =>
      simp
    | tmul x y =>
      specialize h1 x y
      simpa using h1
    | add x y hx hy =>
      have eq1 : ((TensorProduct.congrIsometry f g).toLinearIsometry) (x + y) =
          (TensorProduct.mapIsometry f.toLinearIsometry g.toLinearIsometry) (x + y) := by
        have eq2 : ((TensorProduct.congrIsometry f g).toLinearIsometry) (x + y) =
            ((TensorProduct.congrIsometry f g).toLinearIsometry) x + ((TensorProduct.congrIsometry f g).toLinearIsometry) y := by
          apply map_add
        have eq3 : (TensorProduct.mapIsometry f.toLinearIsometry g.toLinearIsometry) (x + y) =
            (TensorProduct.mapIsometry f.toLinearIsometry g.toLinearIsometry) x + (TensorProduct.mapIsometry f.toLinearIsometry g.toLinearIsometry) y := by
          apply map_add
        rw [eq2, eq3]
        rw [hx, hy]
      exact eq1
  exact h2
