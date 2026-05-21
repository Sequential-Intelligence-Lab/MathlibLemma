import Mathlib

lemma Finset.sum_Ioo_inv_pow_le {α : Type*} [LinearOrderedField α]
    (p : ℕ) (hp : 2 ≤ p) (k n : ℕ) :
    (∑ i ∈ Finset.Ioo k n, ((i : α) ^ p)⁻¹) ≤ (2 : α) * (k + 1 : α)^(1 - p) := by
  sorry
