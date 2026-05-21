import Mathlib

/-
  NOTE: This lemma is not true under the current assumptions.

  By definition (see `Mathlib/Analysis/Convolution.lean`),
  `MeasureTheory.convolution f g L μ x = ∫ t, L (f t) (g (x - t)) ∂μ`.

  The right-hand side in this file,
  `∫ t, L (f (x - t)) (g t) ∂μ`, corresponds to the change of variables `t ↦ x - t`.
  To justify that change of variables, one typically needs additional hypotheses such as
  measurability of the map and invariance of `μ` under translations/negation
  (e.g. `[BorelSpace G]`, `[IsAddLeftInvariant μ]`, `[IsNegInvariant μ]`, etc.).

  Without such assumptions, the two integrals need not be equal.
  -/

lemma convolution_eq_integral_comp_sub
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [AddCommGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
  [MeasurableSpace G]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  (μ : MeasureTheory.Measure G)
  (L : E →L[𝕜] E' →L[𝕜] F)
  (f : G → E) (g : G → E') (x : G) :
  MeasureTheory.convolution f g L μ x
    = ∫ t, L (f (x - t)) (g t) ∂μ :=
by
  sorry
