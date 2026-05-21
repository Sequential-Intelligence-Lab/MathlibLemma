import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat



variable {α β γ δ : Type*}

open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

open scoped ENNReal BigOperators

lemma Measure.dirac_smul_eq_dirac_iff {a : α} {c : ℝ≥0∞} :
    c • Measure.dirac a = Measure.dirac a ↔ c = 1 := by
  constructor
  · -- Assume c • dirac a = dirac a, prove c = 1
    intro h
    have h1 : (c • Measure.dirac a) Set.univ = Measure.dirac a Set.univ := by
      rw [h]
    have h2 : (c • Measure.dirac a) Set.univ = c * (Measure.dirac a Set.univ) := by
      simp [Measure.smul_apply]
    have h3 : Measure.dirac a Set.univ = 1 := by
      simp [Measure.dirac_apply]
    rw [h2] at h1
    rw [h3] at h1
    simp at h1
    exact h1
  · -- Assume c = 1, prove c • dirac a = dirac a
    intro hc
    rw [hc]
    all_goals
      simp