import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma derivWithin_univ_eq_deriv'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (x : 𝕜) :
    derivWithin f Set.univ x = deriv f x := by
  have h_main : derivWithin f Set.univ x = deriv f x := by
    rw [show (derivWithin f Set.univ x) = (derivWithin f Set.univ) x by rfl]
    -- Use the lemma `derivWithin_univ` to rewrite `derivWithin f Set.univ` as `deriv f`
    rw [derivWithin_univ]
    <;>
    simp [Function.funext_iff]
    <;>
    aesop
  
  apply h_main