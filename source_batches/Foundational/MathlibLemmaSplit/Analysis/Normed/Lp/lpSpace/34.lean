import Mathlib

lemma lp.norm_eq_ciSup_apply_real {α : Type*}
    [Nonempty α] {p : ℝ≥0∞} :
    ∀ f : lp (fun _ : α => ℝ) ∞, ‖f‖ = ⨆ i, |f i| := by
  sorry
