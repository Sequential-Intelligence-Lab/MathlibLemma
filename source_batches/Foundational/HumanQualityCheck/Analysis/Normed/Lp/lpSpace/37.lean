import Mathlib

lemma norm_le_ciSup_apply' {α : Type*} [TopologicalSpace α] [Nonempty α]
    (f : BoundedContinuousFunction α ℝ) :
  ‖f‖ ≤ ⨆ i : α, |f i| := by
  rw [BoundedContinuousFunction.norm_eq_iSup_norm]
  simp only [Real.norm_eq_abs]
  exact le_refl _
