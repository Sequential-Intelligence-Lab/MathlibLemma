import Mathlib

-- 31. A lemma about Bernstein approximation commuting with affine maps
lemma bernsteinApproximation_affine
    {E F : Type*} [AddCommGroup E] [TopologicalSpace E] [Module ℝ E] [ContinuousSMul ℝ E]
    [AddCommGroup F] [TopologicalSpace F] [Module ℝ F] [ContinuousSMul ℝ F]
    (f : C(I, E)) (L : E →L[ℝ] F) (b : F) :
    ∀ n, bernsteinApproximation n (L.comp f + ContinuousMap.const _ b) =
         L.comp (bernsteinApproximation n f) + ContinuousMap.const _ b := by
  sorry
