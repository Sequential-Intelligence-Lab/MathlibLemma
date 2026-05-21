import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma CompHausLike.of_injective {P : TopCat.{u} → Prop}
    (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CompHausLike.HasProp P X] :
    Function.Injective (fun _ : Unit => (CompHausLike.of P X)) := by
  have h_main : Function.Injective (fun _ : Unit => (CompHausLike.of P X)) := by
    intro u₁ u₂ h
    cases u₁ <;> cases u₂ <;> simp_all
    <;> aesop
  
  exact h_main