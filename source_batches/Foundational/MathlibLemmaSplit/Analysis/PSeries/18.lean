import Mathlib

lemma Finset.sum_Ioo_inv_sq_tendsto_atTop {α : Type*} [LinearOrderedField α]
    (k : ℕ) :
    Tendsto (fun n => ∑ i ∈ Finset.Ioo k n, ((i : α) ^ 2)⁻¹) atTop
      (𝓝 (∑' i, ((i + k) : α) ^ (-2))) := by
  sorry
