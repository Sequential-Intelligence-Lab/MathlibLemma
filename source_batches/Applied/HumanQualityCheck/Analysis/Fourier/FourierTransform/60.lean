import Mathlib

/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 61: Fourier transform of a compactly supported function is entire (skeleton)
/-
  NOTE: This is a *skeleton* statement.

  As stated, `IsCompact (Function.support f)` alone is not enough to make the integral
  `∫ x : ℝ, Complex.exp (Complex.I * (z * (x : ℂ))) * f x` well-behaved as a function of `z`:

  - we still need measurability / (Bochner) integrability hypotheses on `f` (compact support does
    not imply measurability or integrability);
  - to conclude `AnalyticOn` one typically uses a theorem about analytic dependence under the
    integral sign, which requires domination/uniform integrability on compact sets of parameters.

  A provable lemma would usually assume something like `AEStronglyMeasurable f`, `Integrable f`
  (or `IntegrableOn` on the compact support), and then appeal to a suitable “parametric integral is
  analytic” result.
  -/
lemma Real.fourierIntegral_entire_of_compact_support
  (f : ℝ → ℂ) (hcomp : IsCompact (Function.support f)) :
  AnalyticOn ℂ (fun z => ∫ x : ℝ, Complex.exp (Complex.I * (z * (x : ℂ))) * f x) Set.univ := by
  sorry
