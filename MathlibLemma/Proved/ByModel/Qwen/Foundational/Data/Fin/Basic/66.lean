import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

def Fin.castIso {m n : ℕ} (h : m = n) : Fin m ≃ Fin n :=
  { toFun := fun a => ⟨a.val, h ▸ a.is_lt⟩
    invFun := fun b => ⟨b.val, h.symm ▸ b.is_lt⟩
    left_inv := fun a => Fin.ext rfl
    right_inv := fun b => Fin.ext rfl }