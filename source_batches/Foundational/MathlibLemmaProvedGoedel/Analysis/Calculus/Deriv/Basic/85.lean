import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma derivWithin_inter_self
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) (x : 𝕜) :
    derivWithin f (s ∩ s) x = derivWithin f s x := by
  have h₁ : s ∩ s = s := by
    apply Set.ext
    intro x
    simp [Set.mem_inter_iff]
    <;> tauto
  
  have h₂ : derivWithin f (s ∩ s) x = derivWithin f s x := by
    rw [h₁]
    <;>
    simp_all
  
  apply h₂