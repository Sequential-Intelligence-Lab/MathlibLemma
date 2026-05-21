import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma deriv_iterate_succ
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (n : ℕ) (x : 𝕜)
    (hf : ∀ k ≤ n, DifferentiableAt 𝕜 (fun y => (f^[k]) y) x) :
    deriv (fun y => (f^[n.succ]) y) x =
      deriv (fun y => f (f^[n] y)) x := by
  have h_fun_eq : (fun y : 𝕜 => (f^[n.succ]) y) = (fun y : 𝕜 => f (f^[n] y)) := by
    funext y
    rw [Function.iterate_succ_apply']
    <;> simp [Function.comp_apply]
    <;> ring_nf
  
  have h_deriv_eq : deriv (fun y : 𝕜 => (f^[n.succ]) y) x = deriv (fun y : 𝕜 => f (f^[n] y)) x := by
    rw [h_fun_eq]
    <;>
    simp_all [Function.comp_apply]
    <;>
    ring_nf
  
  exact h_deriv_eq