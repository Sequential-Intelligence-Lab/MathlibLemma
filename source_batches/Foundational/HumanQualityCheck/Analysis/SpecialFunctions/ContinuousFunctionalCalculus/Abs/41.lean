import Mathlib

lemma CFC.negPart_le_cfcₙ_norm {A}
    [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    (a : A) :
    a⁻ ≤ cfcₙ (fun x : ℝ ↦ ‖x‖) a := by
  by_cases ha : IsSelfAdjoint a
  ·
    have hmono : cfcₙ (fun x : ℝ ↦ x⁻) a ≤ cfcₙ (fun x : ℝ ↦ ‖x‖) a := by
      refine cfcₙ_mono (R := ℝ) (A := A) (p := IsSelfAdjoint) (a := a) ?_
      intro x _hx
      -- `x⁻ = (-x) ⊔ 0 ≤ |x| = ‖x‖`.
      have : (-x) ⊔ (0 : ℝ) ≤ ‖x‖ := by
        refine sup_le ?_ ?_
        · simpa [Real.norm_eq_abs] using (neg_le_abs x)
        · simpa [Real.norm_eq_abs] using (abs_nonneg x)
      simpa [_root_.negPart_def] using this
    simpa [CFC.negPart_def] using hmono
  ·
    have hneg : a⁻ = 0 := CFC.negPart_eq_zero_of_not_isSelfAdjoint (A := A) ha
    have hnonneg : 0 ≤ cfcₙ (fun x : ℝ ↦ ‖x‖) a := by
      refine cfcₙ_nonneg ?_
      intro x _hx
      exact norm_nonneg x
    simpa [hneg] using hnonneg

  /-
  Note:
  This inequality is mathematically true, and the core comparison can be proved without assuming
  `[IsTopologicalRing A] [T2Space A]` (see `CFC.negPart_le_cfcₙ_norm`).

  However, in Mathlib the usual way to rewrite the right-hand side as `CFC.abs a` goes through the
  bridge lemma `CFC.abs_eq_cfcₙ_norm` (and ultimately the `sqrt` API), which is currently stated under
  `[IsTopologicalRing A] [T2Space A]`. So dropping these assumptions makes the *statement with
  `CFC.abs`* unavailable to prove with the existing library lemmas, even though the underlying
  mathematics remains valid.
  -/
lemma CFC.abs_negPart_le_abs {A}
    [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    (a : A) :
    a⁻ ≤ CFC.abs a := by
  sorry
