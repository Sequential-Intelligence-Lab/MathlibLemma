import Mathlib

lemma Finset.sum_Ioc_inv_sq_ge {α : Type*} [LinearOrderedField α] {k n : ℕ}
    (hk : k ≠ 0) (hkn : k ≤ n) :
    (∑ i ∈ Finset.Ioc k n, ((i : α) ^ 2)⁻¹) ≥ (n : α)⁻¹ - (k : α)⁻¹ := by
  sorry
