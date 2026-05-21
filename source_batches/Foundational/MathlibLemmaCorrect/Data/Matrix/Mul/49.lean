import Mathlib

lemma vecMul_injective_iff [NonUnitalSemiring α] [Fintype m]
    (A : Matrix m n α) :
    Function.Injective (fun v => v ᵥ* A) ↔
      ∀ v, v ᵥ* A = 0 → v = 0 := by
  sorry
