import Mathlib

lemma RingHom.IsBoundedWrt_of_norm_le {α β : Type*} [NormedRing α] [NormedRing β]
    (f : α →+* β) :
    RingHom.IsBoundedWrt (fun x => ‖x‖) (fun y => ‖y‖) f := by
  sorry
