import Mathlib

open scoped Interval
open Set
open MeasureTheory

theorem Real.integral_exp (a b : ℝ) :
    ∫ x in a..b, Real.exp x = Real.exp b - Real.exp a := by
  classical
  -- Derivative of exp on [a, b]
  have hderiv : ∀ x ∈ Set.Icc a b, HasDerivAt Real.exp (Real.exp x) x := by
    intro x hx
    simpa using Real.hasDerivAt_exp x
  -- Continuity of exp on [a, b]
  have hcont : ContinuousOn Real.exp (Set.Icc a b) :=
    (Real.continuous_exp).continuousOn
  -- Integrability of exp on [a, b] (continuous on a compact set)
  have hinter : MeasureTheory.IntegrableOn (fun x => Real.exp x) (Set.Icc a b) :=
    hcont.integrableOn_compact isCompact_Icc
  -- Apply the fundamental theorem of calculus, part 2
  simpa using
    (intervalIntegral.integral_deriv_eq_sub
      (f := Real.exp) (f' := fun x => Real.exp x)
      (a := a) (b := b)
      hderiv hcont hinter)