import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_ne_dirac_iff_exists_measurableSet_of_nontrivial
    [Nonempty α] [MeasurableSingletonClass α] {x y : α} :
    Measure.dirac x ≠ Measure.dirac y ↔
      ∃ s, MeasurableSet s ∧ x ∈ s ∧ y ∉ s := by
  constructor
  · -- Assume `Measure.dirac x ≠ Measure.dirac y`, prove `∃ s, MeasurableSet s ∧ x ∈ s ∧ y ∉ s`
    intro h
    have h2 : x ≠ y := by
      by_contra h_eq
      have h_eq2 : Measure.dirac x = Measure.dirac y := by
        rw [show y = x by tauto]
      contradiction
    use {x}
    constructor
    · -- Show that {x} is measurable
      apply measurableSet_singleton
    constructor
    · -- Show that x ∈ {x}
      simp
    · -- Show that y ∉ {x}
      intro h3
      have h3' : y = x := by
        simp at h3 ⊢
        tauto
      have h4 : x = y := by
        tauto
      have h5 : x ≠ y := h2
      contradiction
  · -- Assume `∃ s, MeasurableSet s ∧ x ∈ s ∧ y ∉ s`, prove `Measure.dirac x ≠ Measure.dirac y`
    rintro ⟨s, hs, hx, hy⟩
    by_contra h_eq
    have h1 : Measure.dirac x s = Measure.dirac y s := by
      rw [h_eq]
    have h2 : Measure.dirac x s = 1 := by
      rw [Measure.dirac_apply]
      simp [hs, hx]
    have h3 : Measure.dirac y s = 0 := by
      rw [Measure.dirac_apply]
      simp [hs, hy]
    rw [h2, h3] at h1
    all_goals norm_num at h1
