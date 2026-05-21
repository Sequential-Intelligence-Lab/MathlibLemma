import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- The cumulant generating function is the supremum over affine functionals given by the Legendre
    transform of the log mgf. -/
lemma cgf_eq_sup_affine
    (ht : t ∈ interior (integrableExpSet X μ)) :
    cgf X μ t
      = sup (fun m : ℝ ↦ t * m - sup (fun λ : ℝ ↦ λ * m - cgf X μ λ)) := by
  sorry
