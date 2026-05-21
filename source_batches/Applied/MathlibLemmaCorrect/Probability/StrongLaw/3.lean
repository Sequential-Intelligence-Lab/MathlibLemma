
-/

/-! #### Measure / probability / truncation / integrability -/
lemma truncation_le_self_abs {α} (f : α → ℝ) (A : ℝ) :
    (fun x => |truncation f A x|) ≤ fun x => |f x| := by
  ext x
  exact le_of_eq (by simp [abs_truncation_le_abs_self])
