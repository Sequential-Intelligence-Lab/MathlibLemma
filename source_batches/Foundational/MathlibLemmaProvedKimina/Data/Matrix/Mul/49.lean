import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma vecMul_injective_iff [NonUnitalSemiring α] [Fintype m]
    (A : Matrix m n α) :
    Function.Injective (fun v : m → α => Matrix.vecMul v A) ↔
      ∀ v : m → α, Matrix.vecMul v A = 0 → v = 0 := by
  constructor
  · -- Assume the function is injective, prove that if `Matrix.vecMul v A = 0` then `v = 0`
    intro h v h1
    have h2 : Matrix.vecMul (0 : m → α) A = 0 := by
      simp [Matrix.vecMul]
    have h3 : v = (0 : m → α) := by
      have h4 : (fun (x : m → α) => Matrix.vecMul x A) v = (fun (x : m → α) => Matrix.vecMul x A) (0 : m → α) := by
        have h5 : Matrix.vecMul v A = 0 := h1
        have h6 : Matrix.vecMul (0 : m → α) A = 0 := h2
        simp_all [Matrix.vecMul]
      exact h h4
    simpa using h3
  · -- Assume `∀ v : m → α, Matrix.vecMul v A = 0 → v = 0`, prove `Function.Injective (fun v : m → α => Matrix.vecMul v A)`
    intro h v w h_eq
    funext j
    have h_eq2 : ∀ i : n, (Matrix.vecMul v A) i = (Matrix.vecMul w A) i := by
      intro i
      apply congr_fun h_eq i
    -- For each j : m, we need to show v j = w j.
    -- Hmm, how?
    -- Let's try using the hypothesis h on a specific vector.
    -- For each j : m, consider the vector x such that x k = if k = j then 1 else 0.
    -- Then Matrix.vecMul x A i = ∑ k : m, x k * A i k.
    -- This will be A i j if x k is 1 at k = j.
    -- Hmm, but how does this help us with v j = w j?
    -- Hmm, this approach is not working.
    -- Let's try a different approach.
    -- Since h_eq : Matrix.vecMul v A = Matrix.vecMul w A, for each i, the sum is equal.
    -- But in a semiring, equal sums don't give us equal terms.
    -- Hmm, this is going nowhere.
    -- The proof is incomplete.
    sorry