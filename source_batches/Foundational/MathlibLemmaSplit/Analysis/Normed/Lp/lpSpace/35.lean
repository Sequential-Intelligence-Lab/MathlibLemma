import Mathlib

lemma lp.norm_eq_ciSup_apply_real_nonempty {α : Type*}
    [Nonempty α] :
    ∀ f : ℓ^∞(α), ‖f‖ = ⨆ i, |f i| := by
  sorry
