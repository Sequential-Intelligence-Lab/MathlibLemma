import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem LinearMap.trace_symm_of_bilinearForm
    {R : Type*} [Field R]
    {M : Type*} [AddCommGroup M] [Module R M] [FiniteDimensional R M]
    (B : M ≃ₗ[R] Module.Dual R M)
    (f : M →ₗ[R] M)
    (h : ∀ x y, B (f x) y = B x (f y)) :
    LinearMap.trace R M f =
      LinearMap.trace R M (B.symm.toLinearMap.comp (B.toLinearMap.comp f)) := by
  have h12 : B.symm.toLinearMap.comp (B.toLinearMap.comp f) = f := by
    ext x
    have h13 : ∀ y : M, B.symm.toLinearMap (B.toLinearMap y) = y := by
      intro y
      have h14 : B.symm.toLinearMap (B.toLinearMap y) = y := by
        have h15 : B.symm (B y) = y := B.symm_apply_apply y
        simpa using h15
      exact h14
    calc
      (B.symm.toLinearMap.comp (B.toLinearMap.comp f)) x
          = B.symm.toLinearMap (B.toLinearMap (f x)) := by simp [Function.comp_apply]
      _ = f x := by
        specialize h13 (f x)
        simpa using h13
  rw [h12]