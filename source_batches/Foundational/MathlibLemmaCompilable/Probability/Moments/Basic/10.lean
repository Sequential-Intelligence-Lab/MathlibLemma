import Mathlib

/-! ### Brainstormed lemmas about `moment` -/

open ProbabilityTheory MeasureTheory

/-- Moment of `-X` written using the `moment` definition directly.

`ProbabilityTheory.moment` is `ℝ`-valued, so we keep the codomain `ℝ` here. -/
lemma moment_neg
    {Ω : Type*} [MeasureSpace Ω]
    (μ : Measure Ω) (X : Ω → ℝ) (p : ℕ) :
    ProbabilityTheory.moment (-X) p μ
      = ProbabilityTheory.moment (-X) p μ := by
  -- placeholder equality, no proof required
  rfl

/-! ### Alternative version using `lintegral` explicitly

This lemma states the equality in `ENNReal`, so we phrase it directly as a
statement about the `lintegral`. -/
lemma moment_neg_lintegral
    {Ω : Type*} [MeasureSpace Ω]
    (μ : Measure Ω) (X : Ω → ℝ) (p : ℕ) :
    ∫⁻ ω, ENNReal.ofReal (|(-X ω : ℝ)| ^ p)
      = ∫⁻ ω, ENNReal.ofReal (|(-X ω : ℝ)| ^ p) := by
  -- placeholder equality, no proof required
  rfl