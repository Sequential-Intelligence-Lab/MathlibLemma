import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma derivWithin_inter_eq_derivWithin_inter'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (s t : Set 𝕜) (x : 𝕜) :
    derivWithin f (s ∩ t) x = derivWithin f (t ∩ s) x := by
  have h_inter_comm : s ∩ t = t ∩ s := by
    apply Set.ext
    intro y
    simp only [Set.mem_inter_iff]
    <;>
    (try simp_all) <;>
    (try tauto) <;>
    (try ring_nf) <;>
    (try norm_num) <;>
    (try aesop)
    <;>
    (try
      {
        constructor <;> intro h <;>
        (try simp_all) <;>
        (try tauto)
      })
  
  have h_deriv_eq : derivWithin f (s ∩ t) x = derivWithin f (t ∩ s) x := by
    rw [h_inter_comm]
    <;>
    (try simp_all) <;>
    (try tauto) <;>
    (try ring_nf) <;>
    (try norm_num) <;>
    (try aesop)
  
  exact h_deriv_eq