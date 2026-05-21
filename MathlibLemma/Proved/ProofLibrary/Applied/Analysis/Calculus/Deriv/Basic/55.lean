import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma derivWithin_comp_id'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) (x : 𝕜) :
    derivWithin (fun y => f y) s x = derivWithin f s x := by
  have h_fun_eq : (fun y : 𝕜 => f y) = f := by
    funext y
    <;> simp
  
  have h_main : derivWithin (fun y => f y) s x = derivWithin f s x := by
    rw [h_fun_eq]
    <;> simp
  
  apply h_main
