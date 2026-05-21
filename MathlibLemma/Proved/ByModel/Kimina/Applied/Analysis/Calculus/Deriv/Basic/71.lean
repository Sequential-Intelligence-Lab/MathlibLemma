import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem t1 : ∀ (n : ℕ), n.succ = n + 1 := by
  intro n
  rfl


theorem t2 : ∀ (f : ℝ → ℝ) (n : ℕ) (x : ℝ), f^[n.succ] x = f (f^[n] x) := by
  intro f n x
  simp [Function.iterate_succ_apply']


theorem t3
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (n : ℕ) (x : 𝕜)
    (hf : ∀ k ≤ n, DifferentiableAt 𝕜 (fun y => (f^[k]) y) x) :
    deriv (fun y => (f^[n.succ]) y) x =
      deriv (fun y => f (f^[n] y)) x := by
  have h_eq : (fun y : 𝕜 => (f^[n.succ]) y) = (fun y : 𝕜 => f (f^[n] y)) := by
    funext y
    have h1 : (f^[n.succ]) y = f (f^[n] y) := by
      -- Use t1 and t2 here.
      have h2 : n.succ = n + 1 := t1 n
      rw [h2]
      -- Now need to show f^[n + 1] y = f (f^[n] y)
      -- This is true by definition of function iteration.
      simp [Function.iterate_succ_apply']
    exact h1
  rw [h_eq]