import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma deriv_comp_id'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (x : 𝕜) :
    deriv (fun y => f y) x = deriv f x := by
  have h_fun_eq : (fun y => f y) = f := by
    funext z
    rfl
  
  have h_deriv_eq : deriv (fun y => f y) x = deriv f x := by
    rw [h_fun_eq]
    <;>
    simp_all
  
  exact h_deriv_eq
